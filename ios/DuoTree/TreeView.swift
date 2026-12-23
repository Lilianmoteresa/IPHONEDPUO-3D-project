import UIKit
import WebKit
import simd

/// Shows tree.html full screen and tells it, on every frame, three things only the phone knows:
/// the hinge angle, where the fold and the camera are on the glass, and where the viewer's eyes are.
final class TreeView: UIView, WKScriptMessageHandler, WKNavigationDelegate {
    private let tracker = HeadTracker()
    private let sound = SoundPlayer()
    private let webView: WKWebView
    private var displayLink: CADisplayLink?
    private var isSending = false
    private var isRunning = false

    private var hingeAngle: CGFloat?
    private var fold: CGRect?
    private var cameraPoint = CGPoint.zero
    private var state = "off"

    override init(frame: CGRect) {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        webView = WKWebView(frame: .zero, configuration: configuration)
        super.init(frame: frame)

        backgroundColor = .black
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.scrollView.backgroundColor = .black
        webView.scrollView.isScrollEnabled = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.configuration.userContentController.add(self, name: "duo")
        webView.navigationDelegate = self
        addSubview(webView)

        // The preview layer exists only so the system can compute the camera's rotation; it is never visible.
        tracker.previewLayer.frame = CGRect(x: 0, y: 0, width: 2, height: 2)
        tracker.previewLayer.opacity = 0
        layer.addSublayer(tracker.previewLayer)
        tracker.onStateChange = { [weak self] state in
            self?.state = state.rawValue
        }

        addInteraction(UIHingeInteraction { [weak self] _, update in
            self?.hingeAngle = update.hinge?.angle
            self?.setNeedsLayout()
        })

        loadPage()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    private func loadPage() {
        guard let url = Bundle.main.url(forResource: "tree", withExtension: "html"),
              let html = try? String(contentsOf: url, encoding: .utf8) else { return }
        // A fixed address, so that names and photos saved by the page are still there next time.
        webView.loadHTMLString(html, baseURL: URL(string: "https://duo-tree.local/"))
    }

    /// The system may reclaim the page's memory while the app is in the background; start it again.
    func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
        isSending = false
        sound.setMusic(false)
        loadPage()
    }

    // MARK: Lifecycle

    override func layoutSubviews() {
        super.layoutSubviews()
        webView.frame = bounds
        updateRegions()
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        // A showpiece: keep the screen on while it is open.
        UIApplication.shared.isIdleTimerDisabled = window != nil
    }

    func setActive(_ active: Bool) {
        guard active != isRunning else { return }
        isRunning = active
        displayLink?.invalidate()
        displayLink = nil
        sound.setActive(active)
        if active {
            tracker.start()
            let link = CADisplayLink(target: self, selector: #selector(tick))
            link.add(to: .main, forMode: .common)
            displayLink = link
        } else {
            tracker.stop()
        }
    }

    // MARK: Where things are on the glass

    /// Ask the system where the fold and the camera cutout are within this view.
    private func updateRegions() {
        guard bounds.width > 0, bounds.height > 0 else { return }

        // Fold: it only counts if it spans the view in one direction.
        fold = reservedRegions(kind: .division, options: [.includeInactive])
            .map(\.frame)
            .first { $0.width >= bounds.width * 0.9 || $0.height >= bounds.height * 0.9 }

        // Camera: the smallest occlusion region is the camera cutout; if none is found, assume top center.
        let occlusion = reservedRegions(kind: .occlusion, options: [.includeInactive]).map(\.frame)
            .min { $0.width * $0.height < $1.width * $1.height }
        cameraPoint = occlusion.map { CGPoint(x: $0.midX, y: $0.midY) } ?? CGPoint(x: bounds.midX, y: 8)
    }

    // MARK: Talking to the page

    @objc private func tick() {
        // Skip a beat rather than let messages queue up.
        guard !isSending else { return }
        isSending = true
        let now = CACurrentMediaTime()

        var fields: [String] = []
        fields.append("a:" + (hingeAngle.map { number(Double($0)) } ?? "null"))
        fields.append("f:" + (fold.map { "[\(number($0.minX)),\(number($0.minY)),\(number($0.width)),\(number($0.height))]" } ?? "null"))
        fields.append("c:[\(number(cameraPoint.x)),\(number(cameraPoint.y))]")
        fields.append("s:'\(state)'")

        if let sample = tracker.latest, now - sample.time < 0.6 {
            // Tens of milliseconds pass between seeing a face and showing the picture; look slightly ahead to make up for it.
            let lead = Float(min(now - sample.time, 0.05)) + 0.03
            let p = sample.position + sample.velocity * lead
            fields.append("e:[\(number(Double(p.x))),\(number(Double(p.y))),\(number(Double(p.z)))]")
        }
        if let hand = tracker.latestHand, now - hand.time < 0.25 {
            let spread = hand.spread.map { number(Double($0)) } ?? "null"
            fields.append("h:{d:\(spread),x:\(number(Double(hand.x))),y:\(number(Double(hand.y))),s:\(number(Double(hand.size))),t:\(number(hand.time))}")
        } else {
            fields.append("h:null")
        }

        let script = "window.duo&&window.duo({" + fields.joined(separator: ",") + "});0"
        webView.evaluateJavaScript(script) { [weak self] _, _ in
            self?.isSending = false
        }
    }

    private func number(_ value: Double) -> String {
        value.isFinite ? String(format: "%.4f", value) : "0"
    }

    func userContentController(_ controller: WKUserContentController, didReceive message: WKScriptMessage) {
        guard let body = message.body as? [String: Any], let type = body["t"] as? String else { return }
        switch type {
        case "hand":
            tracker.isHandEnabled = (body["on"] as? Bool) ?? false
        case "sfx":
            guard let name = body["k"] as? String else { return }
            sound.play(name, volume: (body["v"] as? NSNumber)?.floatValue ?? 1)
        case "music":
            sound.setMusic((body["on"] as? Bool) ?? false)
        case "haptic":
            switch body["k"] as? String {
            case "success": UINotificationFeedbackGenerator().notificationOccurred(.success)
            case "medium": UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            default: UIImpactFeedbackGenerator(style: .soft).impactOccurred()
            }
        default:
            break
        }
    }
}

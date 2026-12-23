import SwiftUI

@main
struct DuoTreeApp: App {
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            TreeContainer(isActive: scenePhase == .active)
                .ignoresSafeArea()
                .statusBarHidden()
                .persistentSystemOverlays(.hidden)
                .preferredColorScheme(.dark)
        }
    }
}

struct TreeContainer: UIViewRepresentable {
    var isActive: Bool

    func makeUIView(context: Context) -> TreeView { TreeView(frame: .zero) }

    func updateUIView(_ view: TreeView, context: Context) { view.setActive(isActive) }
}

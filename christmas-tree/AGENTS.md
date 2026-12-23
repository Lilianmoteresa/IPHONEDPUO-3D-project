# 给 AI agent 的说明

Reply in the language the user writes in. 用用户的语言回答。 英文文档是 `*.en.md`，内容和中文版对应，改一份就同步另一份。

下面的路径都从 `christmas-tree/` 文件夹算起。

## 结构

- `index.html`：整个作品，单个文件，没有外部依赖。WebGL2 粒子、互动、音效、字体都在里面。
- `ios/DuoTree/tree.html`：和 `index.html` 相同的一份，给 app 用。改了一份就复制到另一份。
- `ios/DuoTree/TreeView.swift`：每帧把折叠角度、折痕位置、眼睛和手的位置通过 `window.duo({...})` 交给网页。
- `ios/DuoTree/HeadTracker.swift`：前置摄像头加 Vision，找眼睛和手掌。画面不保存、不上传。
- `提示词.md`：给用户复制的提示词。`提示词工程.md`：制作过程、每一步的提示词和踩过的坑，改效果前先看。`口播稿.md`：分享视频的口播稿。
- `ios/DuoTree/SoundPlayer.swift`、`Sounds/`：app 用的声音。网页版的声音由代码现场合成。

在 `index.html` 里常改的地方：默认设置搜 `const S = Object.assign`（`to` 是名字，`msg` 是祝福语）；四个效果的顺序搜 `const FX`；隔空挥手的灵敏度搜 `function wave`；界面文字以中文为准，英文对照表搜 `const EN`，新增文字用 `tr()` 或 `say()`，并在表里补上英文。

## 先选版本

| 用户的设备 | 做法 |
|---|---|
| 普通 iPhone、安卓手机、平板、电脑 | 直接打开 https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/ 。iPhone 可以在 Safari 里“添加到主屏幕” |
| iPhone Duo，没有 Mac | 同上，展开成平面用 |
| iPhone Duo，有 Mac | 装 app，见下一节 |
| 其他折叠屏 | 用 Chrome 打开同一个网址，展开或半折都行 |

用户想改成自己的内容时，改 `index.html`，在浏览器里确认四个效果都正常，再问用户要不要发布。发布可以用用户自己的 GitHub Pages：新建公开仓库，放入 `index.html`，在 Settings → Pages 里选 main 分支。发布后任何人都能看到，所以先得到用户同意，并确认页面里没有不想公开的名字。

## 装到 iPhone Duo

1. 检查：Mac 上 `xcodebuild -version` 要 27.2 以上，手机要 iOS 27.1 以上。
2. 把 `ios/DuoTree.xcodeproj/project.pbxproj` 里的两处 `com.example.duotree` 改成用户自己的唯一标识，例如 `com.<用户名>.duotree`。不改会签名失败。
3. 请用户在 Xcode → Settings → Accounts 登录自己的 Apple ID。不要索要密码。
4. 请用户在 Signing & Capabilities 里把 Team 选成自己的账号。
5. 请用户用数据线连接手机并点“信任”，再到“设置 → 隐私与安全性 → 开发者模式”打开并重启。
6. 编译并运行到手机。命令行的写法：
   `xcrun devicectl list devices` 找到设备，然后
   `xcodebuild -project ios/DuoTree.xcodeproj -scheme DuoTree -destination 'id=<设备 id>' -derivedDataPath build -allowProvisioningUpdates build`，再
   `xcrun devicectl device install app --device <设备 id> build/Build/Products/Debug-iphoneos/DuoTree.app`。
   命令行不顺利，就请用户在 Xcode 里选中手机，点左上角的三角形。
7. 第一次打开提示“不受信任的开发者”时，请用户到“设置 → 通用 → VPN 与设备管理”点信任，再允许使用相机。

## 没有 iPhone Duo

不要装 app，直接用 `index.html`。Chromium 系浏览器在折叠屏半折时，会用 Viewport Segments 和 Device Posture 接口把树放到折痕上（搜 `function webFold`）；浏览器不提供准确角度，所以固定按 110° 画。

## 做别的主题

形状由 `Shapes` 里的函数生成：每个函数返回 N 个点的位置，切换效果就是让每个点从旧位置飞到新位置。新主题要加一个 `Shapes` 函数，在 `const pts` 里登记它算出的点，再把它放进 `FX`。折叠屏的投影在 `makeLayout`、`makePanel` 和 `panelVP`，换主题时不用动。

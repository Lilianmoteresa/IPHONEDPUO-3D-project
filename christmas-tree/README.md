中文 | [English](README.en.md)

# 3D 圣诞树

一棵由几万个光点组成的圣诞树。左右滑动，它会变成星云、名字和蝴蝶结树；还能写名字、挂照片、放烟花。

![圣诞树预览](docs/preview.jpg)

**现在就玩：[https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/](https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/)**，手机、电脑都能打开，不用安装。

| 你有什么 | 用哪个 | 效果 |
|---|---|---|
| 普通手机、平板、电脑 | 上面的网址，或下载 `index.html` 在电脑上双击 | 平面画面，滑动、写名字、挂照片、烟花都有 |
| 折叠屏手机，展开成平面用 | 同一个网址 | 和普通手机一样，画面更大 |
| 安卓折叠屏，半折着用（Chrome） | 同一个网址 | 树立在折痕上，不跟踪眼睛（只在模拟器里试过） |
| iPhone Duo + Mac | `ios/` 里的 app | 裸眼 3D：跟着折叠角度和你的眼睛走 |

## 让 AI agent 帮你做一棵

把这段发给 Claude Code、Codex 之类的 agent：

```text
请打开 https://github.com/Lilianmoteresa/IPHONEDPUO-3D-project ，把仓库下载到我的电脑，先读 christmas-tree/AGENTS.md。
然后问我一个问题：我用的是什么手机、有没有 Mac。根据我的回答选最合适的版本，帮我一直做到能玩为止。
我是新手：你能做的都直接做，只有必须我亲手点的地方才告诉我，一次说一步。
```

想改名字送朋友，或者用同样的做法做别的东西，看[提示词](提示词.md)。想知道它是怎么一步步做出来的，看[提示词工程](提示词工程.md)。想拍视频分享，看[口播稿](口播稿.md)。

## 怎么玩

- 右上角“全屏”按钮，或按键盘 F：进入、退出全屏。iPhone 如果提示不支持，在 Safari 里“添加到主屏幕”，从图标打开就是全屏
- 右上角“EN / 中文”：切换语言。第一次打开会跟随浏览器的语言；发给国外朋友可以用 [https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/#en](https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/#en)，直接是英文
- 左右滑动：换效果（星光树、星云、名字、蝴蝶结树）
- 点一下空白处：出现菜单（写名字、挂照片、烟花、音乐）
- 两指张开、捏合：打散、收拢

名字和照片只存在你自己的浏览器里，不会上传。

## iPhone Duo 版

需要 Mac、Xcode 27.2 以上、iOS 27.1 以上、一根数据线，免费 Apple ID 就行。免费账号装的 app 7 天后要重装一次。自己动手装，看 [ios/安装说明.md](ios/安装说明.md)。

“隔空挥手换效果”是新加的，还没在真机上验证。遇到编译报错或不灵敏，欢迎提 issue。

## 致谢与许可

代码用 MIT 许可，见 [LICENSE](../LICENSE)。眼睛跟踪和半折布局来自 [HoloFold](https://github.com/xuluyao27/HoloFold)（MIT）；字体是 Great Vibes 和 Ma Shan Zheng（SIL OFL）。完整许可在 [ios/DuoTree/Licenses.txt](ios/DuoTree/Licenses.txt)，转发时请一起保留。

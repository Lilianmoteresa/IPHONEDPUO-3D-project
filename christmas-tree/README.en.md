[中文](README.md) | English

# 3D Christmas tree

A Christmas tree made of tens of thousands of points of light. Swipe, and it turns into a nebula, a name, or a tree with a big bow. You can also write a name, hang photos and set off fireworks.

![Preview of the Christmas tree](docs/preview.jpg)

**Play it now: [lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree](https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/)**. It works on phones and computers, with nothing to install. It opens in English or Chinese to match your browser, and the button at the top right switches between them. This link always opens in English: [https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/#en](https://lilianmoteresa.github.io/IPHONEDPUO-3D-project/christmas-tree/#en).

| What you have | What to use | What you get |
|---|---|---|
| Any phone, tablet or computer | The link above, or download `index.html` and double-click it on a computer | A flat picture with everything in it: swiping, names, photos, fireworks |
| A foldable phone, opened flat | The same link | The same as a regular phone, only bigger |
| An Android foldable, half folded (Chrome) | The same link | The tree stands on the fold, without eye tracking (only tried in an emulator) |
| An iPhone Duo and a Mac | The app in `ios/` | Glasses-free 3D that follows the fold angle and your eyes |

## Let an AI agent set it up for you

Send this to an agent such as Claude Code or Codex:

```text
Open https://github.com/Lilianmoteresa/IPHONEDPUO-3D-project , download the repository to my computer, and read christmas-tree/AGENTS.md first.
Then ask me one question: which phone I use, and whether I have a Mac. Pick the version that fits my answer and take me all the way until the tree is running.
I'm a beginner. Do everything you can yourself, and only tell me about the steps I have to tap myself, one at a time. Talk to me in English.
```

To change the name for a friend, or to make something else the same way, see the [prompts](prompts.en.md). For the step-by-step story, see [how it was made](how-it-was-made.en.md). To make a video about it, see the [video script](video-script.en.md).

## How to play

- **Full screen**: the button at the top right, or the F key. If an iPhone says it isn't supported, choose "Add to Home Screen" in Safari and open the tree from its icon.
- **Swipe left or right**: change the effect (starlight tree, nebula, name, bow tree).
- **Tap an empty spot**: open the menu, where you can write a name, hang photos, set off fireworks, play music and change settings.
- **Spread or pinch two fingers**: scatter or gather the lights.

Names and photos stay in your own browser. Nothing is uploaded.

## iPhone Duo app

You need a Mac, Xcode 27.2 or later, iOS 27.1 or later and a cable. A free Apple ID is enough, but an app installed with one has to be reinstalled after 7 days. To install it yourself, see [ios/INSTALL.en.md](ios/INSTALL.en.md).

Waving in the air to change the effect is new and hasn't been tested on a real phone yet. If it doesn't build or doesn't respond well, please open an issue.

## Credits and license

The code is under the MIT License, see [LICENSE](../LICENSE). Eye tracking and the half-folded layout come from [HoloFold](https://github.com/xuluyao27/HoloFold) (MIT). The fonts are Great Vibes and Ma Shan Zheng (SIL OFL). The full licenses are in [ios/DuoTree/Licenses.txt](ios/DuoTree/Licenses.txt). Please keep them when you share it.

[中文](安装说明.md) | English

# Install the Christmas tree on an iPhone Duo

You need Xcode 27.2 or later (which needs macOS 26.6 or later), iOS 27.1 or later and a cable. A free Apple ID is enough.

1. Double-click `DuoTree.xcodeproj` to open it in Xcode.
2. Connect the phone to the Mac and tap Trust on the phone.
3. On the phone, open Settings > Privacy & Security > Developer Mode, turn it on and restart. The option only appears after the phone has been connected to Xcode.
4. In Xcode, click the blue DuoTree at the top of the left sidebar, then Signing & Capabilities. For Team, choose your Apple ID, or sign in with Add an Account. Change the Bundle Identifier from `com.example.duotree` to your own, such as `com.yourname.duotree`. If you don't, signing fails.
5. Choose your iPhone Duo in the device list at the top, then click the Run triangle at the top left.
6. If the phone says "Untrusted Developer", go to Settings > General > VPN & Device Management and tap Trust.
7. Open the app and allow the camera.

With a free Apple ID, the app stops opening after 7 days. Run it again from Xcode; your names and photos are still there.

## Getting the best view

- Stand the phone on a table like a small laptop, folded to 100° to 120°, with your face 30 to 50 cm from the screen.
- Move your head slowly from side to side. The depth comes from the movement, and it is stronger with one eye closed.
- To film it, hold the filming phone right next to your eye.

## Changing effects in the air

Wave your palm left or right in front of the front camera to change the effect. To turn this off, open Settings and switch off Wave in the air.

## If something looks wrong

The app follows the phone's language. To switch, tap an empty spot and use the button at the top right.

- The tree follows your head the wrong way: turn on Swap left and right.
- The tree lies on the upright half: turn on Floor on the other half.
- The perspective is too strong or too weak: adjust Eye distance.
- Xcode shows red errors: send the text or a screenshot to your AI agent.

## Files

- `DuoTree/tree.html`: the whole tree and its interaction. It also opens on its own in a browser.
- `DuoTree/TreeView.swift`: passes the fold angle and eye position to the page.
- `DuoTree/HeadTracker.swift`: finds your eyes with the front camera (from HoloFold, MIT License), and reads waves and pinches in the air.

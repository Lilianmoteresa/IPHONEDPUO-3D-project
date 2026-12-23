[中文](提示词工程.md) | English

# How the Christmas tree was made: the prompts behind it

The whole tree was made in conversation with an AI (Claude), with no hand-written code. This page goes through each round: what was asked, what the AI found, and how it was fixed. At the end are templates you can reuse.

"What was asked" is tidied up and translated, with personal details removed. "A better way to ask" was written afterwards; those are not the original words.

## The process

1. Ask whether it can be done, and with what
2. Give references and make a first version as a web page
3. Put it on the foldable phone
4. Film it on the real phone and point out problems, round after round
5. Tidy it up so other people can use it

Step 4 took the most work and helped the most.

## Round 1: find out whether it can be done

**What was asked**: I want to make a glasses-free 3D Christmas tree on an iPhone Duo. Find out what I need to download and how to do it.

**Result**: The AI found that software alone can do it, with no accessories. The phone is half folded, one half as the wall and the other as the floor. The front camera finds your eyes, the hinge reports the fold angle, and each half of the screen is drawn separately for where your eyes are. It also found the open-source project [HoloFold](https://github.com/xuluyao27/HoloFold), where the eye tracking and the half-folded layout come from.

**A better way to ask**

```text
I want to make [the piece] on [the device], and it should [describe the effect in one sentence].
Don't write code yet. First find out:
1. How this effect works, in plain words.
2. Whether there are open-source projects whose license lets me use them.
3. Which devices, software and accounts I need.
4. What the biggest risk is.
Finish with one recommended plan, not a long list for me to choose from.
```

## Round 2: give references, make a first version

**What was asked**: Start with the Christmas tree. It should look like these two pictures and move like this video. I want to pinch it, change it, and add names and photos.

**Result**: The AI turned the two pictures into two styles, a starlight tree and a bow tree. It built a web page first and left the phone app until the page looked right.

**Why it worked**: The pictures say how it looks, the video says how it moves, and the words only add what it can do. Kept apart like that, the three are hard to misread.

**A better way to ask**

```text
Make a 3D Christmas tree.
- Look: follow the mood of these two pictures [attach pictures]. Don't copy them.
- Movement: follow the interaction in this video [attach video].
- Features: write a name, hang photos, set off fireworks.
- Form: start with one HTML file that opens on phones and computers.
When it's done, take screenshots yourself and fix whatever doesn't match the references before you show me.
```

## Round 3: put it on the phone

**What was asked**: I don't know what to install. Can you do it on my computer? The phone is already connected.

**Result**: The AI built and installed the app in Xcode. Three things had to be tapped on the phone by hand: Developer Mode, trusting the developer, and allowing the camera.

**A better way to ask**

```text
Install it on my phone. Do everything you can yourself. For the steps I have to tap myself, give me one at a time, and tell me where to tap and what I will see.
```

## Round 4: feedback from the real phone, looks and controls

**What was asked**: It doesn't look like your video. It's too hard to control; can one swipe change the effect? Can it have sound effects? The nebula doesn't need photos, just a name.

| Problem | Cause | Fix |
|---|---|---|
| Doesn't look like the video | The picture is drawn for your eyes, but the filming phone was somewhere else, so the depth was lost on camera | A filming mode that draws the picture for the camera instead |
| Too hard to control | Touching with several fingers counted as spreading them, and the tree scattered at once | One swipe changes the effect, with any number of fingers. Only a clear spread or pinch counts as one |
| No sound | It hadn't been made yet | Sounds for growing, changing effects, fireworks and opening photos |
| Cluttered nebula | The photos competed with the main subject | No photos, only a glowing name in the middle |

**Why it worked**: There was a video of the real phone. From it, the AI measured that the lens was about 23 cm from the screen, which led to the real reason the depth was missing. Words alone would not have shown that.

## Round 5: feedback from the real phone, tilt, floating and sound

**What was asked**: It feels a bit tilted. Can the fireworks float instead of sticking to the back, as if they burst above the tree? And they need a sound when they burst.

| Problem | Cause | Fix |
|---|---|---|
| Feels tilted | The head moved to one side during a swipe, the picture turned with it and didn't come back | Moving your head still gives depth, but the picture straightens after a few seconds of stillness. Text always stays level |
| Fireworks stuck to the back | They burst behind the tree | They burst above the tree and nearer to the viewer, light up the tree and the floor, and are reflected in the floor |
| No sound | The video had no sound from the app at all | The sounds are now recorded files played by the phone itself. The bursts got more mid-range, because phone speakers can't play very low sounds |

**A better way to ask**

```text
I looked at it on the real phone. Here is a video [attach video]. The problems:
1. [Where] looks [what you see]. I want it to feel like [what it should resemble].
2. When I [what you did], [what happened]. I expected [what you expected].
Find the cause in the video first and tell me in one sentence. Then fix it.
Afterwards, tell me what you tested and what I need to check on the real phone.
```

## Round 6: waving in the air

**What was asked**: Can I interact with the tree without touching it, by swiping in the air?

**Result**: The front camera watches the palm move left or right, and one wave changes the effect once. The easy mistake is to count the hand coming back as a wave the other way. So after each wave, the hand has to settle before the next one counts, and a quick move the other way is ignored.

**Status**: Tested with simulated hand movements, not yet on a real phone.

## Making it again from scratch: the full prompt

This holds the decisions the project ended up with. Another AI will get close, but not to an identical tree.

```text
Make a web page with an interactive 3D Christmas tree.

[Form]
- One HTML file with no outside resources, drawn with WebGL2, that also opens offline.
- Works on computers and phones, with a full-screen button.

[Look]
- About 60,000 points of light form the tree. The layers of branches are clear and get brighter toward the tips. It must not look like fog.
- A glowing ribbon spirals around the tree, with gold and silver-blue baubles, and a star with light rays on top.
- A dark night sky, snow white with a little gold. No blue-purple.
- A handwritten greeting below the tree, with reflections and rings of light on the floor.
- When the page opens, the tree grows from the ground in a spiral, in about 5 seconds.

[Changes]
- One swipe changes the effect, in a loop: starlight tree, nebula, name, bow tree.
- In every effect the same points of light fly to new places. No cross-fading.
- The nebula has a glowing name in the middle with lights circling it, and no photos.

[Interaction]
- A swipe counts once, with one finger or several. Only a clear two-finger spread scatters the lights, and a pinch gathers them.
- Tapping an empty spot opens a menu that hides itself after a few seconds: write a name, hang photos, autoplay, fireworks, music, settings.
- Names and photos stay on the device.

[Fireworks and sound]
- Fireworks rise beside the tree and burst above it, nearer to the viewer. They light up the tree, and sparks fall.
- Separate sounds for rising, bursting, changing effects and growing. The bursts must be clear on small phone speakers.

[Checks]
- Take screenshots at computer and phone sizes, and check that no text leaves the screen or overlaps.
- Test with simulated fingers that one swipe changes only one effect.
- Tell me what you tested and what you didn't.
```

For a foldable phone, send this next:

```text
Put this page into an iPhone Duo app and make it glasses-free 3D.
- The phone sits half folded on a table. Above the fold is the wall, below it is the floor, and the tree stands in front of the fold.
- Use the hinge angle to work out where each half of the screen is in space, then calculate the perspective for each half separately from the position of the eyes. The picture must be continuous across the fold.
- Find both eyes with the front camera, and estimate the distance from an eye spacing of about 6.3 cm. Smooth the result to reduce jitter and delay. Never save or upload the camera image.
- Moving the head gives depth. After a few seconds of stillness the picture straightens itself. Text always stays level.
- Play sounds through the system, not through the page.
- You can use the open-source project HoloFold (MIT License) for eye tracking. Keep its license notice.
```

## What to take away

1. **Web page first, app later.** A page is quick to change and anyone can open it. Move it to the phone once you like it.
2. **Describe one feeling at a time.** "As if it bursts above the tree" helps far more than "improve the fireworks".
3. **Send video, not only words.** The AI can measure distances and angles in it.
4. **Ask for the cause before the fix.** Otherwise the surface changes and the problem stays.
5. **Keep the controls simple.** If one swipe can do it, don't make people remember gestures.
6. **Ask what was tested.** Only the real phone can tell you about depth, loudness and feel.
7. **Remove personal details before you share.** That means names, email addresses, developer accounts and paths on your computer. You can ask like this:

```text
I'm going to make this project public. Check every file for my name, email addresses, accounts, developer team ID and paths on my computer. List what you find, then replace it with example values. Keep the license notices for third-party code and fonts.
```

# WidgetKit

**Team:** Rainer Loisinger and Nicolas Taitl

A ~7 minute lightning talk on WidgetKit, with a small live demo: a boss-fight widget based on
[Dungeons & Deadlines](https://github.com/loisi105/dungeons_and_deadlines) (commit `ea4001e`, code and art reused with the repo owner's approval).

## What's in here

- `slides.pdf`: 7 slides (about 7 minutes)
- `Demo/`: a SwiftUI app plus a widget extension

## The demo

A dragon has 1000 HP and a 60 minute deadline. The **Attack** button in the widget deals 100 damage
without opening the app. The dragon gets angrier as the deadline nears (Calm, Angry, Enraged, Berserk),
even when the app is closed.

It shows: timelines (one entry now, one per upcoming phase, one at the deadline), interactive widgets
(`Button(intent:)`), shared data (App Group `UserDefaults`), reloading from the app, three widget families
(`systemSmall`, `systemMedium`, `accessoryCircular`) and tinted/clear Home Screen modes.

## How to run

1. `open Demo/BossWidgetDemo.xcodeproj`
2. Choose an iOS 26 simulator and press Run.
3. Long-press the Home Screen, tap **+**, and add the **Boss** widget.

In the app: **Attack**, **Skip ahead** (jump to the next phase) and **Reset**.

## Needs

- Xcode 26 and an iOS 26 simulator
- No device, no signing team, no API keys, no dependencies

## Files

```
Demo/
├── Shared/               in both targets: Boss.swift (state, storage, AttackIntent), BossArt.swift, PixelArt.swift, PixelPainter.swift
├── BossWidgetDemo/       the app
└── BossWidgets/          the widget extension
```

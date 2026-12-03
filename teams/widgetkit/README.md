# WidgetKit

**Team:** Nicolas Taitl ([@backblech69](https://github.com/backblech69)), Rainer Loisinger ([@loisi105](https://github.com/loisi105))

**Slides:** [slides.pdf](slides.pdf) (Keynote source: [slides.key](slides.key))

## What is it?

WidgetKit shows your app's content outside your app: as widgets on the Home Screen and Lock Screen, as watch complications, Live Activities and controls. The system renders widgets ahead of time from a timeline you provide.

## When would you use it?

- Information people read at a glance, such as a countdown or a progress bar
- One-tap actions that don't need the app, such as ticking off a task or starting a timer

## What the demo shows

A dragon has 1000 HP and a 60 minute deadline. "Attack" deals 100 damage, and the dragon gets angrier as the deadline nears, even when the app is closed. "Skip ahead" in the app jumps to the next phase.

- **Timeline:** one entry now, one per upcoming phase, one at the deadline
- **Interactivity:** `Button(intent: AttackIntent())` in the widget
- **Shared data:** app and widget use the same App Group `UserDefaults`
- **Reload:** the app reloads the timelines after each change
- **Families:** `systemSmall`, `systemMedium`, `accessoryCircular`
- **Liquid Glass:** glass buttons in the app; the widget stays readable on tinted and clear Home Screens

The dragon and some code come from [Dungeons & Deadlines](https://github.com/loisi105/dungeons_and_deadlines).

## Project structure

```
Demo/
├── Shared/              compiled into app and widget
│   ├── Models/          BossState, Phase: the fight and its rules
│   ├── Persistence/     saving the fight in the App Group
│   ├── Intents/         AttackIntent: the widget's button action
│   ├── Views/           views both targets show
│   ├── Styling/         colors
│   └── Art/             the pixel-art dragon
├── BossWidgetDemo/      the app (MVVM)
│   ├── App/             entry point
│   ├── Views/           FightView and its parts
│   └── ViewModels/      FightViewModel: state and actions
└── BossWidgets/         the widget extension
    ├── App/             widget bundle (entry point)
    ├── Widgets/         BossWidget: configuration and previews
    ├── Timeline/        entry and provider: what is shown when
    └── Views/           one view per widget family, Components/ for parts
```

In the app and widget folders, `Resources/` holds the asset catalogs and `Supporting/` holds the entitlements (and the widget's `Info.plist`).

## How to run it

1. Open `Demo/BossWidgetDemo.xcodeproj`
2. Choose an iOS 26 (or newer) simulator
3. Press Run
4. Go to the Home Screen and add the "Boss" widget

In the app: **Attack**, **Skip ahead** (jump to the next phase) and **Reset** (start a new fight).

**Needs:** Xcode 26 or newer, iOS 26 or newer. No device, signing team, API keys or dependencies.

## What was hard?

- App and widget are separate processes. They only see the same data through an App Group.
- The app has to call `WidgetCenter.shared.reloadAllTimelines()` after a change, or the widget keeps showing the old state.
- Tinted and clear Home Screens flatten `Canvas` drawings into a silhouette. An `Image` with `.widgetAccentedRenderingMode(.desaturated)` keeps its detail.
- Widget views are rendered ahead of time, so they have to evaluate the status at `entry.date`, not at the current time.
- In the simulator, some fast repeated taps on "Attack" were lost while the widget was still updating.

## Learn more

- [WidgetKit documentation](https://developer.apple.com/documentation/widgetkit)
- [Keeping a widget up to date](https://developer.apple.com/documentation/widgetkit/keeping-a-widget-up-to-date)
- [Adding interactivity to widgets and Live Activities](https://developer.apple.com/documentation/widgetkit/adding-interactivity-to-widgets-and-live-activities)

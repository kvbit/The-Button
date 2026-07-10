# The Button

A SwiftUI iOS app where every tap triggers a completely unexpected random event.

## Requirements

- Xcode 16+
- iOS 18+
- Swift 5

## Getting Started

1. Open `TheButton.xcodeproj` in Xcode
2. Select your development team in Signing & Capabilities
3. Build and run on simulator or device

## Architecture

```
TheButton/
├── App/              # App entry point and root navigation
├── Models/           # Event, Achievement, Progress models
├── Views/            # SwiftUI screens and components
├── ViewModels/       # MVVM view models
├── Services/         # EventEngine, Persistence, Registries
├── Managers/         # Audio, Haptics, Chaos Mode
├── Animations/       # Reusable animation presets
├── Effects/          # Visual effect overlays
├── Extensions/       # Swift extensions
└── Assets.xcassets/  # App icons and colors
```

## Features

- **500 unique events** across 14 categories
- **Weighted rarity system** (Common 70%, Rare 20%, Epic 7%, Legendary 2%, Impossible 1%)
- **100 achievements** with unlock criteria
- **10 collectible types** with progress tracking
- **6 mini-games** (under 15 seconds each)
- **Chaos Mode** unlocked at 1000 presses
- **Milestone events** every 10/50/100/500/1000 taps
- **Anti-repetition** engine filters recent events
- **Full persistence** via UserDefaults

## Adding New Events

Add a new `ButtonEvent` to `EventRegistry.buildEvents()` — no changes to `EventEngine` required:

```swift
ButtonEvent(
    id: "event_my_new_event",
    title: "My New Event",
    description: "Something amazing happens.",
    rarity: .rare,
    category: .funny,
    animation: .confetti,
    sound: .funny
)
```

## License

MIT

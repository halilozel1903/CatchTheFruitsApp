# Catch the Fruits

[![CI](https://github.com/halilozel1903/CatchTheFruitsApp/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/CatchTheFruitsApp/actions/workflows/ci.yml)

A small reaction game. A fruit jumps around the board twice a second, and you have 20 seconds to tap as many as you can. Written in SwiftUI.

| Game | Time's up |
| :---: | :---: |
| <img src="docs/screenshots/game.png" width="220" alt="Game"> | <img src="docs/screenshots/over.png" width="220" alt="Time's up"> |

## How it works

- [`Game.swift`](CatchTheFruits/Game.swift) has the rules without any UI code: the clock, the place of the fruit, the score and the high score.
- A fruit counts once. After you catch it, the board stays empty until the next one comes.
- The clock stops while the app is in the background.
- [`GameView.swift`](CatchTheFruits/GameView.swift) draws the board. The high score is stored in `UserDefaults`.

There is an [Android version](https://github.com/halilozel1903/CatchTheFruits) too.

## Build

Open `CatchTheFruits.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. There are no dependencies.

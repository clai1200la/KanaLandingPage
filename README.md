# EmojiGrid Daily (MVP Scaffold)

This repo contains the MVP docs plus a SwiftUI iOS app source scaffold for **EmojiGrid Daily**.

## Included
- Product spec: `PRODUCT.md`
- Design system spec: `DESIGN.md`
- Build checklist: `TODO.md`
- App source: `EmojiGridDaily/`
- Tests: `EmojiGridDailyTests/`

## Run (Xcode)
1. Open Xcode (15.4+ or 16+), then create a new iOS App project named `EmojiGridDaily`.
2. Set Interface to `SwiftUI`, Language to `Swift`, and iOS Deployment Target to **17.0**.
3. Replace the generated app source files with the files from:
   - `EmojiGridDaily/App`
   - `EmojiGridDaily/DesignSystem`
   - `EmojiGridDaily/Models`
   - `EmojiGridDaily/Services`
   - `EmojiGridDaily/ViewModels`
   - `EmojiGridDaily/Views`
   - `EmojiGridDaily/Utilities`
4. Add `EmojiGridDaily/Resources/puzzles.json` to the app target (check **Copy items if needed** + target membership).
5. Add the test files from `EmojiGridDailyTests/` into your app’s test target.
6. Build and run on iPhone 15 simulator (or any iOS 17+ simulator/device).

## Verify MVP Flow
1. Open app -> Home tab shows puzzle number + streak card.
2. Tap `Play Today` -> Play tab opens daily puzzle.
3. Enter guesses and submit up to 6 attempts.
4. On completion, result sheet appears.
5. Tap `Share Result` to open iOS share sheet with spoiler-free card.
6. Kill/relaunch app; streak/history remain persisted.

## Notes
- Puzzle selection is deterministic by local date using a fixed anchor date.
- Persistence is local-only via `UserDefaults` encoded snapshot.
- No backend/auth/cloud dependencies.

## Test In VS Code
1. Open `/Users/evan/Desktop/EmojiGrid` in VS Code.
2. Open Terminal in VS Code and run:
   - `xcodebuild -project EmojiGridDaily.xcodeproj -scheme EmojiGridDaily -destination 'platform=iOS Simulator,name=iPhone 17' build`
   - `xcodebuild -project EmojiGridDaily.xcodeproj -scheme EmojiGridDaily -destination 'platform=iOS Simulator,name=iPhone 17' test`
3. Or use the built-in VS Code tasks:
   - `Terminal` -> `Run Task...` -> `iOS: Build (Simulator)`
   - `Terminal` -> `Run Task...` -> `iOS: Test (Simulator)`
4. If your simulator name differs, run:
   - `xcrun simctl list devices available`
   - then replace `name=iPhone 17` in commands/tasks.

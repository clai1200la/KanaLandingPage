# EmojiGrid Daily Build Plan

## Phase 1: Foundation
- [x] Create MVP product spec (`PRODUCT.md`)
- [x] Create visual/system spec (`DESIGN.md`)
- [x] Define implementation plan (`TODO.md`)
- [x] Scaffold SwiftUI folder structure
- [x] Add design token layer (color, spacing, typography)

## Phase 2: Core Domain + Storage
- [x] Create puzzle, guess, daily record, stats models
- [x] Implement puzzle JSON loader
- [x] Implement deterministic date -> puzzle selector
- [x] Implement guess scoring (`correct`/`close`/`wrong`)
- [x] Implement `UserDefaults` persistence store

## Phase 3: Gameplay UX
- [x] Build Home screen
- [x] Build Play screen with clue strip + 6 attempt rows
- [x] Wire guess submit + validation
- [x] Lock state on win/loss
- [x] Show result sheet with summary + replay loop CTA

## Phase 4: Social + Progress Loops
- [x] Implement streak and stats calculations
- [x] Build Stats screen with distribution bars
- [x] Build spoiler-free share card view
- [x] Export share card image and open iOS share sheet

## Phase 5: Content + Quality
- [x] Add puzzle seed JSON with 50+ puzzles
- [x] Add unit tests for date seeding logic
- [x] Add unit tests for scoring logic
- [x] Verify edge cases (new day rollover, completed day relaunch)

## Phase 6: Handoff
- [x] Write run/setup instructions
- [x] List file map for quick onboarding

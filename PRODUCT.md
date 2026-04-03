# EmojiGrid Daily MVP Spec

## 1) Product Summary
EmojiGrid Daily is an iPhone-only daily word puzzle where players decode a phrase from emoji clues.

- One puzzle per day
- 6 attempts max
- Fast play loop with strong streak motivation
- Local-only persistence (no account, no backend)
- Spoiler-free share card for social replay loop

Platform: iOS 17+ (SwiftUI)

## 2) Core Gameplay
Each daily puzzle has:
- `emojiClues` (2-4 emojis)
- `category` label
- `answer`
- `acceptedAnswers` (aliases/variants)

Player loop:
1. Open app and see today’s puzzle + streak context.
2. Enter guess text and submit.
3. Receive row-level feedback color:
- `Correct` (green-indigo accent): exact/accepted answer match.
- `Close` (amber): near match (spelling or semantic proximity heuristic).
- `Wrong` (slate): not close.
4. Repeat up to 6 attempts.
5. On win/loss, show result modal + share CTA + streak impact.

## 3) Screens (MVP)
1. Home
- Hero with puzzle number/day
- Current streak jewel
- Primary CTA: Play Today
- Countdown to next local midnight

2. Puzzle (Active Play)
- Top bar with puzzle number
- Emoji clue strip + category
- 6 attempt rows (history + current state)
- Guess input + submit button
- Inline validation and completion state

3. Result Sheet (after finish)
- Win/Loss headline
- Attempt summary (`x/6`)
- Streak delta
- Share card button
- Return/close action

4. Stats
- Current streak
- Best streak
- Win rate
- Total played
- Guess distribution (1-6)

5. Settings (lightweight)
- Haptics toggle
- Sound toggle (UI-only for MVP)
- Clear local data
- App version row

## 4) User Flows
### First Launch
- Load puzzle pack from bundled JSON.
- Create empty local state in `UserDefaults`.
- Route to Home with active Play CTA.

### Daily Play
- Determine local date key (`yyyy-MM-dd`, device calendar/time zone).
- Deterministically map date -> puzzle index.
- Load or create today’s play record.
- Lock input once solved or 6 attempts used.

### Streak Rules
- Win today and yesterday was won: streak +1.
- Win today and yesterday not won/missed: streak = 1.
- Loss today: streak = 0.
- Best streak updates whenever current streak exceeds best.

### Share Flow
- Build spoiler-free share card image (no answer text, no clue reveal).
- Include puzzle number, attempts used, and mini outcome grid.
- Export image to iOS share sheet.

## 5) Data Model

### Puzzle
- `id: String`
- `emojiClues: [String]`
- `category: String`
- `answer: String`
- `acceptedAnswers: [String]`
- `difficulty: Int` (1-3)

### GuessOutcome
- `correct`
- `close`
- `wrong`

### GuessRecord
- `guess: String`
- `outcome: GuessOutcome`
- `createdAt: Date`

### DailyGameRecord
- `dateKey: String`
- `puzzleID: String`
- `puzzleIndex: Int`
- `attempts: [GuessRecord]`
- `isCompleted: Bool`
- `isWin: Bool`

### PlayerStats
- `currentStreak: Int`
- `bestStreak: Int`
- `totalPlayed: Int`
- `totalWins: Int`
- `guessDistribution: [Int]` (6 buckets)
- `lastCompletedDateKey: String?`

### LocalState
- `history: [String: DailyGameRecord]`
- `stats: PlayerStats`
- `settings: LocalSettings`

## 6) Puzzle JSON Schema
File: `EmojiGridDaily/Resources/puzzles.json`

```json
{
  "version": 1,
  "puzzles": [
    {
      "id": "movie-night",
      "emojiClues": ["🍿", "🎬", "🥤"],
      "category": "Movies",
      "answer": "movie night",
      "acceptedAnswers": ["movie night", "cinema night"],
      "difficulty": 1
    }
  ]
}
```

## 7) Architecture
Simple MVVM with small services:
- `Views`: SwiftUI screens/components
- `ViewModels`: state orchestration
- `Models`: domain + persistence models
- `Services`: puzzle loading, selection, scoring, persistence, sharing
- `DesignSystem`: tokens + reusable styles/components

No backend dependencies.
No async networking path.

## 8) Non-Goals (MVP)
- No multiplayer
- No cloud sync
- No account/auth
- No push notifications
- No remote puzzle delivery

## 9) Acceptance Criteria
- A user can solve a daily puzzle in max 6 attempts.
- Puzzle is deterministic for a given local date.
- History + streak survive app relaunch.
- Share card exports as image and is spoiler-free.
- Seed pack has at least 50 puzzles.
- Unit tests cover date selection and scoring outcomes.

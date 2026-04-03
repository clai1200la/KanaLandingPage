# EmojiGrid Daily Design System + Screen Specs

## 1) Visual Direction
Style: playful, punchy, high-contrast "electric midnight".

- Dark canvas with saturated indigo/pink accents
- Chunky controls and compact, tactile cards
- Strong hierarchy via large display numerals + tight labels
- Minimal taps, high responsiveness, clear state transitions

## 2) Design Tokens

### Color Tokens
- `bg`: `#060E20`
- `surface`: `#0F1930`
- `surfaceHigh`: `#192540`
- `primary`: `#A3A6FF`
- `primaryDeep`: `#6063EE`
- `secondary`: `#FF67AD`
- `accentWarn`: `#FFB148`
- `success`: `#5CE1A8`
- `danger`: `#FF6E84`
- `textPrimary`: `#DEE5FF`
- `textMuted`: `#A3AAC4`

### Type Scale
- `display`: 40/44 bold rounded
- `title`: 28/32 semibold
- `headline`: 22/26 semibold
- `body`: 17/22 regular
- `caption`: 13/16 medium
- `label`: 12/14 bold, uppercase tracking

### Spacing
- `4, 8, 12, 16, 20, 24, 32`

### Radius
- `sm: 10`
- `md: 16`
- `lg: 24`
- `pill: 999`

### Elevation
- Soft indigo shadow for floating CTAs
- Surface layering preferred over hard borders

## 3) Components

### `EGPrimaryButton`
- Height 56
- Full-width pill
- Gradient fill (`primary -> primaryDeep`)
- Uppercase label with slight tracking

### `AttemptRow`
States:
- `correct`: green/primary tinted
- `close`: amber tinted
- `wrong`: low-contrast slate
- `pending`: empty frame

### `StreakJewel`
- Fire icon + current streak
- Small gradient glow backdrop

### `StatCard`
- Compact card for totals and streaks
- Emphasis on value, muted label

### `ShareCardView`
- Spoiler-free layout
- Puzzle number + attempts + mini outcome matrix
- No answer text or emoji clue text

## 4) Screen Details

### Home
- Top title: `EmojiGrid Daily`
- Hero: puzzle number and streak jewel
- Primary CTA: `Play Today`
- Secondary: countdown to next puzzle

### Puzzle Screen
- Emoji clue strip (2-4 emoji)
- Category caption
- 6 attempt rows
- Input + submit button docked near bottom
- End state locks input and opens result sheet

### Result Sheet
- `Solved` or `Out of Attempts`
- Attempt count `x/6`
- Streak context
- `Share Result` primary action

### Stats
- Current streak, best streak, win rate, total played
- Guess distribution bars for attempts 1..6

### Settings
- Haptics toggle
- Sound toggle
- Clear data button with destructive tint

## 5) Motion + Interaction
- Button press scale: `0.98`
- Submit feedback pulse on row insertion
- Result sheet spring on presentation
- Keep transitions under ~250ms for snappy feel

## 6) Accessibility
- Maintain minimum 44pt tap targets
- Dynamic Type support for body and title text
- Ensure contrast against dark surfaces
- Emoji clues mirrored by category text (non-emoji context)

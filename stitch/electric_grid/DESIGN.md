# Design System Document: The Kinetic Pulse

## 1. Overview & Creative North Star
**Creative North Star: "Hyper-Pop Editorial"**

This design system moves beyond the sterile, "templated" look of modern web apps to embrace a high-energy, editorial aesthetic tailored for Gen Z. We reject the "generic AI" look—characterized by flat, predictable grids and anemic colors—in favor of **Hyper-Pop Editorial**. 

This direction pairs the structured authority of a high-end fashion magazine with the kinetic energy of a rhythm game. We achieve this through:
*   **Intentional Asymmetry:** Breaking the vertical rhythm with overlapping elements.
*   **Tonal Depth:** Replacing rigid borders with sophisticated, layered surfaces.
*   **Extreme Typography:** A radical contrast between massive, display-scale headings and tight, functional labels.

---

## 2. Colors & Surface Logic

Our palette is built on "Electric Indigo" and "Vibrant Pink," designed to vibrate against deep, midnight surfaces.

### Surface Hierarchy & Nesting
We do not use lines to separate content. Instead, we use **Tonal Layering**.
*   **The "No-Line" Rule:** 1px solid borders are strictly prohibited for sectioning. 
*   **Nesting Logic:** Treat the UI as physical sheets of acrylic. A `surface-container-low` section should sit on a `background` base. If a card needs to pop, use `surface-container-highest` to create a "natural" lift.

### Signature Textures
*   **Glassmorphism:** All floating modals and top-level navigation must use a `surface` color at 70% opacity with a `24px` backdrop-blur. This makes the UI feel integrated and premium.
*   **The Kinetic Gradient:** Main CTAs and "Success" states should utilize a linear gradient (135°) from `primary` to `primary_container`. This provides "visual soul" that flat colors lack.

| Token | Value | Role |
| :--- | :--- | :--- |
| `primary` | #a3a6ff | Electric Indigo - Main brand actions |
| `secondary` | #ff67ad | Vibrant Pink - High-energy secondary accents |
| `tertiary` | #ffb148 | Amber - Warning/Partial matches |
| `background` | #060e20 | Deep Midnight - The canvas |
| `surface_container` | #0f1930 | Elevated container for grid elements |

---

## 3. Typography: The Voice

We use a dual-typeface system to balance high-energy "hype" with functional readability.

*   **Display & Headlines (Plus Jakarta Sans):** Our "shout." Use `display-lg` for daily scores and `headline-md` for game titles. The tight tracking and bold weight provide a "chunky," premium feel.
*   **Body & Titles (Manrope):** Our "whisper." Manrope’s geometric nature ensures that even at `body-sm`, the instructions and secondary data remain legible during fast-paced play.

**Editorial Rule:** Never center-align more than three lines of text. Use left-alignment with generous `spacing-12` margins to create an "asymmetric" editorial look.

---

## 4. Elevation & Depth

### The Layering Principle
Avoid traditional drop shadows for standard UI elements. Depth is achieved by "stacking" surface tiers. 
*   *Example:* Place a `surface_container_lowest` emoji cell inside a `surface_container_high` grid section. This creates "inward" depth (a debossed look) without a single stroke.

### Ambient Shadows & Ghost Borders
*   **Ambient Shadows:** For "floating" items (like the "Share Result" button), use a `48px` blur at 8% opacity. The shadow color must be a tint of `primary`, not black.
*   **The "Ghost Border":** If a button needs more definition against a complex background, use the `outline_variant` at **15% opacity**. A 100% opaque border is a failure of the system.

---

## 5. Components

### The Emoji Grid (Core Component)
*   **Shape:** `rounded-md` (1.5rem). 
*   **Style:** Use a very subtle radial gradient from `surface_container_high` to `surface_container_lowest`.
*   **Interaction:** On "Correct" state, transition background to `success` with a subtle white "inner-glow" (Glassmorphism).

### Chunky Buttons
*   **Height:** Minimum `48pt` to ensure high-energy, "fat-finger" friendly play.
*   **Rounding:** `rounded-full` for Primary; `rounded-lg` for Secondary.
*   **Typography:** All-caps `label-md` with `+5%` letter spacing for an authoritative feel.

### Sleek Progress Badges
*   **Style:** High-contrast `secondary` text on a `secondary_container` background.
*   **Depth:** Apply a `glassmorphism` effect—badges should feel like small jewels floating above the content.

### Inputs & Cards
*   **No Dividers:** Use `spacing-6` or `spacing-8` to create "islands" of content. 
*   **Negative Space:** Use `spacing-10` as the default internal padding for cards to ensure the "clean background" feel requested.

---

## 6. Do’s and Don’ts

### Do
*   **Do** lean into the "chunky" feel. High-energy Gen Z brands should feel tactile.
*   **Do** use `display-lg` typography for numbers. Make the score the hero.
*   **Do** overlap elements (e.g., an emoji popping out of a card boundary) to break the grid.

### Don't
*   **Don’t** use pure black (#000000) for shadows. Use a dark Indigo tint.
*   **Don’t** use 1px lines to separate list items. Use a `4px` height shift in background color or simply more white space.
*   **Don’t** use "Generic AI" prompts for icons. Use bold, thick-stroke custom SVG icons that match the `outline` token weight.

---

## 7. Accessibility Note
While we prioritize "punchy" colors, always ensure `on_primary` text maintains a 4.5:1 contrast ratio against the `primary` background. In Dark Mode, use `surface_bright` sparingly to highlight critical interactive zones.
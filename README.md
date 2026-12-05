# Kana Chow – In-Home Childcare (San Francisco)

One-page website. Everything is in `index.html`. No build step.

## Before going live (3 edits in `index.html`)
1. **Email:** search for `REPLACE_WITH_KANA_EMAIL@example.com` and put Kana's real email.
2. **Overtime rate:** `OVERTIME_RATE = 75` (currently a placeholder, 1.5x). Change if needed.
3. **Photo:** replace the Unsplash image `src` with Kana's real photo (e.g. drop `kana.jpg` in this folder and use `src="kana.jpg"`).
4. Replace the placeholder testimonials with real ones.

## How the forms work
Forms send to Kana's email through [FormSubmit](https://formsubmit.co) (free, no account).
The **first** submission sends Kana an activation email. She must click "Activate" once; after that every booking/question arrives in her inbox. She approves a booking by replying to the parent.

## Hosting (free)
GitHub Pages: repo Settings → Pages → Deploy from branch → `main` / root.

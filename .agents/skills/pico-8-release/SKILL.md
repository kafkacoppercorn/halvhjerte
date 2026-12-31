---
name: pico-8-release
description: Prepare a finished PICO-8 game for local review when the director requests release preparation. Covers artwork, fonts, retrospective, licensing, README and a local web release of the latest game.
---

# Prepare for release

**First release** — Start only when the director says the game is finished and asks to prepare it for release. Complete each step in order.

**Subsequent releases** — When preparing an update to an already published game, preserve previously approved artwork, typography, licensing and documentation unless changes are necessary or requested. Append new prototypes to `PROTOTYPES.md` in the established voice. Update the README where applicable. Rebuild the release and present it to the director for approval before publishing.

1. **Cover art** — Create and present the cover art to the director. Iterate based on their feedback until they explicitly approve it. Save the approved artwork as a PICO-8 cartridge label in `assets/cover.p8`.

2. **Title font** — Ask the director whether they want to choose a font from [Google Fonts](https://fonts.google.com/) or provide their own font file. Wait for their choice before continuing.
   - If they choose Google Fonts, download the selected font and its license from the [official Google Fonts repository](https://github.com/google/fonts).
   - If they provide their own font, use the supplied file and preserve any accompanying license.
   - Save the font and license in `assets/fonts/`. Replace the previous pair when changing fonts. Keep redistributable font files and their licenses in Git so a fresh clone can rebuild offline. Use a single font file in `.woff2`, `.woff`, `.ttf` or `.otf` format.

3. **Prototype retrospective** — Generate `PROTOTYPES.md` from the complete Git history. Review each numbered prototype commit, its message and the actual changes it introduced. Write the document as a cohesive retrospective with a consistent voice throughout.
   - Begin with `# Game title prototypes`.
   - Give each prototype a heading in the format `## Prototype NN — Short title`, matching its Git commit subject.
   - Follow each heading with a blank line and one short, thoughtfully written paragraph describing what changed.
   - Keep the prose concise, evocative and accessible. Focus on the experience of playing the game. Leave the reasoning behind decisions in Git.
   - Include every numbered prototype in chronological order, including rejected experiments.
   - Present the document to the director for review. If they are dissatisfied, ask what they would like changed about the writing and revise accordingly. Continue until the director explicitly approves the document.

4. **Game license** — Ask the director how they want others to use the game. Briefly explain the options, including keeping all rights reserved or licensing code and original assets separately. Wait for their decision. Record the chosen terms and copyright holder in `LICENSE` as appropriate. Preserve `LICENSE.template` and third-party notices. The template’s MIT license does not decide the game’s license.

5. **README** — Create `README.md` for the public repository. Give visitors a compelling introduction to the game, written in a voice that reflects its character. Avoid unnecessary spoilers. Explain the director’s licensing choice and distinguish it from the template license. Present the README to the director and iterate based on their feedback until explicitly approved.

6. **Build release** — Commit the approved source assets and documents locally without a prototype number. From the project root run `.agents/skills/pico-8-release/scripts/finalize`. Export only the latest numbered prototype on HEAD. The script applies the approved cartridge label and keeps the PICO-8 export as separate `game.html` and `game.js` files in `build/release/`. Use a minimal `index.html` with the styled title and an iframe pointing to `game.html`. Load the external font from `fonts/` and include the license files. Keep the release folder together. Leave the prototype history in `PROTOTYPES.md` and Git, with no picker or descriptions on the page. Previous builds are preserved under `build/previous-*/`. If needed, set `PICO8` to the executable path.

7. **Present release** — Share `build/release/index.html` with the director. Iterate based on their feedback and rebuild the release as necessary until the director explicitly approves publication.

Stop at local review. Once publication is explicitly authorized, hand the approved build to `pico-8-publish`. Never push during release preparation.

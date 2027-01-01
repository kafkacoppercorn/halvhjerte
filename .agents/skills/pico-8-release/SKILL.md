---
name: pico-8-release
description: Prepare a finished PICO-8 game for local review when the director requests release preparation. Covers artwork, fonts, licensing, README and web and cartridge exports of the latest game.
---

# Prepare for release

**First release** — Start only when the director says the game is finished and asks to prepare it for release. Complete each step in order.

**Subsequent releases** — When preparing an update to an already published game, preserve previously approved artwork, typography, licensing and documentation unless changes are necessary or requested. Update the README where applicable. Rebuild the release and present it to the director for approval before publishing.

1. **Cover art** — Create and present the cover art to the director. Iterate based on their feedback until they explicitly approve it. Save the approved artwork as a PICO-8 cartridge label in `assets/cover.p8`.

2. **Title font** — Ask the director whether they want to choose a font from [Google Fonts](https://fonts.google.com/) or provide their own font file. Wait for their choice before continuing.
   - If they choose Google Fonts, download the selected font and its license from the [official Google Fonts repository](https://github.com/google/fonts).
   - If they provide their own font, use the supplied file and preserve any accompanying license.
   - Save the font and license in `assets/fonts/`. Replace the previous pair when changing fonts. Keep redistributable font files and their licenses in Git so a fresh clone can rebuild offline. Use a single font file in `.woff2`, `.woff`, `.ttf` or `.otf` format.

3. **Game license** — Ask the director how they want others to use the game. Briefly explain the options, including keeping all rights reserved or licensing code and original assets separately. Wait for their decision. Record the chosen terms and copyright holder in `LICENSE` as appropriate. Preserve `LICENSE.template` and third-party notices. The template’s MIT license does not decide the game’s license.

4. **README** — Create `README.md` for the public repository. Give visitors a compelling introduction to the game, written in a voice that reflects its character. Avoid unnecessary spoilers. Explain the director’s licensing choice and distinguish it from the template license. Present the README to the director and iterate based on their feedback until explicitly approved.

5. **Build release** — Commit the approved source assets and documents locally without a prototype number. From the project root run `.agents/skills/pico-8-release/scripts/finalize`. If needed, set `PICO8` to the executable path. The script applies the approved cover to the latest numbered prototype on HEAD. It derives the lowercase filename from the game title and the revision number from the prototype commit. It preserves any previous release under `build/previous-*/` and creates three outputs in `build/release/`.
   - `gh-pages/` contains the styled title and iframe in `index.html`, the player in `game.html` and `game.js`, the external font and the licenses. Omit the prototype picker and descriptions.
   - `<title>-r<number>.p8.png` is the playable PICO-8 cartridge with the approved label.
   - `<title>-r<number>.zip` contains only the unmodified PICO-8 export at the archive root. Preserve both filenames, `game.html` and `game.js`.

6. **Present release** — Share `build/release/gh-pages/index.html`, the cartridge and the ZIP with the director. Iterate based on their feedback and rebuild as necessary until the director explicitly approves publication.

Stop at local review. Once publication is explicitly authorized, hand the approved build to `pico-8-publish`. Never push during release preparation.

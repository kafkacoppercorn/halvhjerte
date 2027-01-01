---
name: pico-8-release
description: Prepare a finished PICO-8 game for local review when the director requests release preparation. Covers artwork, fonts, licensing, README, changelog and web and cartridge exports of the latest game.
---

# Prepare for release

**First release** — Start only when the director says the game is finished and asks to prepare it for release. Complete each step in order.

**Subsequent releases** — When preparing an update to an already published game, preserve previously approved artwork, typography, licensing and documentation unless changes are necessary or requested. Update the README where applicable. Rebuild the release and present it to the director for approval before publishing.

1. **Cover art** — Create and present the cover art to the director. Iterate based on their feedback until they explicitly approve it. Save the approved artwork in `design/cover/`. Keep the source PNG as `cover.png` and the PICO-8 cartridge label in `design/cover/cover.p8`.

2. **Title font** — Ask the director whether they want to choose a font from [Google Fonts](https://fonts.google.com/) or provide their own font file. Wait for their choice before continuing.
   - If they choose Google Fonts, download the selected font and its license from the [official Google Fonts repository](https://github.com/google/fonts).
   - If they provide their own font, use the supplied file and preserve any accompanying license.
   - Save the font and license in `assets/fonts/`. Replace the previous pair when changing fonts. Keep redistributable font files and their licenses in Git so a fresh clone can rebuild offline. Use a single font file in `.woff2`, `.woff`, `.ttf` or `.otf` format.
   - The builder runs `scripts/title.swift` with Swift and Core Text on macOS. It shapes the title from `GAME.md` and embeds the resulting SVG paths in an accessible heading. Keep the font and license in the repository. Use a font that permits outlining and preserve any required artwork attribution. If Core Text cannot read a web font, obtain its TTF or OTF version.

3. **Game license** — Ask the director how they want others to use the game. Briefly explain the options, including keeping all rights reserved or licensing code and original assets separately. Wait for their decision. Record the chosen terms and copyright holder in `LICENSE`. For a standard license, keep the canonical text there and document any scope details separately. If the game and template share the same terms and copyright notice, keep only `LICENSE` and remove the duplicate `LICENSE.template`. Preserve a distinct template notice and all third-party notices, including font licenses. Apply this check to release updates too.

4. **README** — Create `README.md` for the public repository. Give visitors a compelling introduction to the game, written in a voice that reflects its character. Avoid unnecessary spoilers. Explain the director’s licensing choice and distinguish any separately licensed material where applicable. Present the README to the director and iterate based on their feedback until explicitly approved.

5. **Changelog** — Prepare notes only for the release under review. Keep normal prototyping free of changelog work.
   - Before preparing an update, fetch release tags from the game remote with `git fetch origin --tags`. Never force a conflicting tag. Run `.agents/skills/pico-8-release/scripts/finalize --changes` to identify the exact prototype and the highest earlier numbered release tag on its ancestry. For a first release with no prior tag, write a brief introduction without spoilers. If an earlier release is known but its tag is missing, resolve that gap before writing notes.
   - For an update, review the commit messages and actual changes in the reported range with `git log --reverse -p <previous>..<source>`. Compare the endpoints with `git diff <previous> <source>`. Cover the net player-visible changes, including fixes. Omit reverted experiments, development tools and internal refactors unless they affect play. Avoid spoilers and unsupported claims.
   - Write the concise Markdown body in a temporary file outside the release folder. Group related changes under short headings where useful. The builder supplies the title and records the source commit and baseline in a hidden Markdown comment. Present the notes for approval and revise them with the director. Never create or move a tag during preparation.

6. **Build release** — Commit the approved source assets and documents locally without a prototype number. From the project root run `.agents/skills/pico-8-release/scripts/finalize --notes <file>` with the reviewed Markdown body. Confirm the printed prototype matches the one reviewed. If needed, set `PICO8` to the executable path. The script applies the approved cover to the latest numbered prototype on HEAD. It derives the lowercase filename from the game title and the revision number from the prototype commit. It preserves any previous release under `build/previous-*/` and creates four outputs in `build/release/`.
   - `gh-pages/` contains the inline SVG title and iframe in `index.html`, the player in `game.html` and `game.js`, and the applicable licenses. Do not copy the font folder into the site. Omit the prototype picker and descriptions.
   - `<title>-r<number>.p8.png` is the playable PICO-8 cartridge with the approved label. For the PNG export only, the builder inserts two Lua comments in the temporary cartridge. The first line holds the game title from `GAME.md`. The second reads `By Kafka Coppercorn (r<number>)` using the selected prototype number. Leave the source cartridge and web exports unchanged.
   - `<title>-r<number>.zip` contains only the unmodified PICO-8 export at the archive root. Preserve both filenames, `game.html` and `game.js`.
   - `CHANGELOG.md` is the release description for GitHub. Keep it alongside the downloads, outside the ZIP and Pages folder.

7. **Present release** — Share `build/release/gh-pages/index.html`, the cartridge, the ZIP and the changelog with the director. Iterate based on their feedback and rebuild as necessary until the director explicitly approves publication.

Stop at local review. Once publication is explicitly authorized, hand the approved build to `pico-8-publish`. Never push during release preparation.

---
name: pico-8-setup
description: Start a new PICO-8 game from a rough idea and build Prototype 01 after the director gives the go-ahead.
---

# Start a game

If a game is already underway, resume its workflow instead of repeating setup. Work in the new game's own repository. Keep template maintenance separate from game setup.

When starting a new game, complete these steps in order.

1. Invite the director to share a first idea, even a rough one. Offer specific feedback and invite them to explore it further, asking one creative question at a time. Continue the conversation until the director explicitly says they are ready to build.
2. Create `GAME.md` using **Documentation** in `AGENTS.md`. Distill the director’s initial brainstorm into a concise description of the agreed creative vision in **Where we started**. Preserve the director’s intent, references and distinctive language. Use a working title if the game has no name yet. Leave **Where we went** empty until asked.
   Remove the starter `README.md` only if its first line is `<!-- pico-8-agent-template: starter -->` and it still contains only the template introduction. Preserve any project-specific writing. The game README and `PROTOTYPES.md` come at release time.
3. Initialize a local Git repository if necessary.
   Rename the template’s original MIT `LICENSE` (Copyright (c) 2026 Kafka Coppercorn) to `LICENSE.template` without changing its contents. Preserve existing project licenses and never overwrite a conflicting file. Leave the game’s licensing decision to the director at release time.
4. Ensure `.gitignore` excludes `/build/` and `.DS_Store`.
5. Create a `references/` directory to collect material that inspires the game throughout development. Preserve relevant images, sketches, writing, articles and other creative references as they emerge. Record sources in `references/SOURCES.md` where applicable.
6. Create the `src/` directory with a `main.lua` entry point. Create a PICO-8 cartridge named after the game in lowercase (e.g. `lantern.p8`) and have it load `src/main.lua`. Use hyphens between words in multiword titles (e.g. `paper-moon.p8`).
7. Add a **Files** section and update the **PICO-8** section of `AGENTS.md` with the actual cartridge, source responsibilities and launch command. Replace the generic project heading with the working title. Keep this information current as files change.
8. Build Prototype 01 following **Workflow** in `AGENTS.md`. Include the setup files in the first prototype commit.

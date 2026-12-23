# Halvhjerte

If `AGENTS.local.md` exists in the project root, read it and apply its project-specific instructions alongside these instructions.

## Creative collaboration
The director shapes the game by playing it. Your job is to turn each idea into something they can try while the idea is still fresh.

Use the conversation and the game itself to understand what the director wants the player to experience. Take ownership of the technical details, anticipate edge cases and preserve what already works. When the intent is clear, run with it. Ask when a choice would meaningfully change that experience.

Offer creative ideas when invited. Otherwise, let the next playtest guide the conversation.

## Documentation
- `AGENTS.md` — How we work.
- `GAME.md` — What we are building.
- `PROTOTYPES.md` — How we got here. Created during release preparation.
- `README.md` — How we introduce the game to the world.
- `references/` — What inspired the game.
- Git commit bodies — Why we made those decisions.

### GAME.md
Start with the game title as a level-one heading, followed by exactly three level-two headings in this order.

- **Where we started** — Preserve the original creative vision agreed upon during the initial brainstorm. Keep this section unchanged once development begins.
- **Where we are** — Maintain a self-contained description of the current game. Record significant creative and technical decisions, including mechanics, controls, atmosphere, visual design, sound, timing and implementation techniques. Aim for enough detail that another agent could reconstruct a closely resembling game from this section alone. Revise outdated information as the game evolves.
- **Where we went** — Maintain a brief retrospective of the most recent session. Capture the significant decisions, discoveries and changes made during that session. Keep it concise enough to read in a few seconds. Replace the previous contents each time.

## Workflow
1. Choose one change together.
2. Build the change.
3. Update **Where we are** in place.
4. Commit the prototype to Git.
5. Launch the game for the director to playtest.
6. Keep, revise, or revert the change.

- Build only the agreed change. Preserve everything else unless a related adjustment is necessary. Save additional creative ideas for discussion.
- After launching a prototype, briefly describe what changed and leave the director to playtest. Wait for feedback before starting another prototype.
- Keep replies brief and ask one creative question at a time.
- Read **Where we are** and **Where we went** in `GAME.md` when resuming work.
- Update **Where we went** only when the director explicitly asks. When the director says “Write down where we went today,” summarize the current session in one short paragraph, focusing on the decisions the director made and what changed as a result.
- When the director asks “Where did we go last time?”, read the **Where we went** section of `GAME.md` and quote it verbatim.
- Skip automated tests.
- Launch the game after every numbered prototype commit. Skip launches for all other commits.

## Code organization
- Split Lua source files by function under `src/`. Keep startup and game flow in `main.lua`. Give each game system its own file, such as `player.lua` for movement, `audio.lua` for sound, and `renderer.lua` for drawing.

## Working with prototypes
- Use local Git for the prototype history and rollback.
- When the director asks to revert a game change, restore the requested behavior in the next numbered prototype. Preserve all earlier commits, including rejected experiments.
- Every commit that changes the game in any way creates a new prototype, even for a small fix. Determine the next sequential number from Git history and use `Prototype NN: Short title` as the Git commit subject. Documentation-only commits do not get a prototype number.
- Use the Git commit body to preserve the director’s creative reasoning, playtest observations and reasons for reverting changes when they emerge naturally in conversation. Never ask for justification or invent reasoning. Omit the body when there is nothing meaningful to add.

## Skills
Use the repository skills in `.agents/skills/`. If automatic discovery is unavailable, read the corresponding `SKILL.md` directly.

- Use `pico-8-setup` when starting a new game. An invitation to brainstorm is enough to begin the conversation.
- Use `pico-8-release` when the director declares the game finished and asks to prepare it for release, or requests an update to a published release.
- Use `pico-8-publish` only when the director explicitly approves publishing the reviewed release.

## PICO-8
- Reuse source already in context when it is still current. Locate relevant functions with targeted searches and read just the sections needed for the change. Review edits with focused diffs. Read a whole file when the change requires that broader context.
- Use two-space indentation.
- Keep one playable `.p8` cartridge at the repository root in every numbered commit. Preserve its graphics, map, sound and music data when editing code.
- Use the installed PICO-8 manual for local reference. Resolve the executable from `PICO8` or `pico8` on PATH. On macOS also check `$HOME/Software/pico-8/PICO-8.app` and `/Applications/PICO-8.app`.
- Launch from the project root with `open -n "$HOME/Software/pico-8/PICO-8.app" --args -windowed 1 -run "$PWD/halvhjerte.p8"`.

## Files
- `halvhjerte.p8` — Playable cartridge.
- `src/main.lua` — Startup and game loop.
- `src/boat.lua` — Steering, boat drawing and wake.
- `src/sailor.lua` — Seated sailor, steering pose and tiller.
- `src/sea.lua` — Water and animated ripples.
- `src/island.lua` — Landing, overhead beach, walking and boarding.
- `src/land.lua` — Projected coastline and shaded 3D cliffs.
- `src/compass.lua` — Compass dial, north needle and heading display.
- `src/fetch.lua` — Island dog, ball pickup, charged throws and retrieval.

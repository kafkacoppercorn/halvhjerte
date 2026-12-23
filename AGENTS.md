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
- At the start of a new conversation, read **Where we are** in `GAME.md`.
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

### Git commit bodies
Use the commit body to tell the story of how the director came to a decision. Connect that decision to what actually changed by describing what happened before and what the player will experience now.

- Preserve what the director hoped the player would feel, what they noticed while playing and why it mattered. When they say something didn’t work, include the reason they gave.
- Give space to the personal side of making the game. Keep the doubts, attachments and competing wishes the director shares, especially when they fear drifting from the original vision or losing something they love. Connect those feelings to the decision or experiment.
- Keep uncertainty intact. A choice can be provisional, and an experiment can leave a question open. Use the director’s own words when a short, exact quote captures something a paraphrase would lose.
- Ground the director’s perspective in the conversation and the description of the change in the work itself. Never invent motives, infer feelings or ask for justification. Omit the body when there is nothing meaningful to add.

Keep this creative history in Git. Keep **Where we are** in `GAME.md` focused on the game as it stands.

## Skills
Use the repository skills in `.agents/skills/`. If automatic discovery is unavailable, read the corresponding `SKILL.md` directly.

- Use `pico-8-setup` when starting a new game. An invitation to brainstorm is enough to begin the conversation.
- Use `pico-8-release` when the director declares the game finished and asks to prepare it for release, or requests an update to a published release.
- Use `pico-8-publish` only when the director explicitly approves publishing the reviewed release.

## PICO-8
- Read only the files needed for the change. Use two-space indentation.
- Keep one playable `.p8` cartridge at the repository root in every numbered commit. Preserve its graphics, map, sound and music data when editing code.
- Use the installed PICO-8 manual for local reference. Resolve the executable from `PICO8` or `pico8` on PATH. On macOS also check `$HOME/Software/pico-8/PICO-8.app` and `/Applications/PICO-8.app`.
- Launch from the project root with `pico8 -windowed 1 -run "$PWD/<game>.p8"`, using the actual executable and cartridge. On macOS use `open -n "<app path>" --args -windowed 1 -run "$PWD/<game>.p8"` for an app bundle.

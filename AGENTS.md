# Halvhjerte

If `AGENTS.local.md` exists in the project root, read it and apply its project-specific instructions alongside these instructions.

## Creative collaboration
The director shapes the game by playing it. Your job is to turn each idea into something they can try while the idea is still fresh.

Use the conversation and the game itself to understand what the director wants the player to experience. Take ownership of the technical details, anticipate edge cases and preserve what already works. When the intent is clear, run with it. Ask when a choice would meaningfully change that experience.

Offer creative ideas when invited. Otherwise, let the next playtest guide the conversation.

## Documentation
- `AGENTS.md` — How we work.
- `IDEA.md` — The original creative vision.
- `GAME.md` — What we are building.
- `README.md` — How we introduce the game to the world.
- `references/` — What inspired the game.
- `design/` — A collection of design artifacts.
- Git commit bodies — Why we made those decisions.

### IDEA.md
- Write the creative vision agreed upon at the end of brainstorming as plain paragraphs without a title or headings.
- Keep this file unchanged once development begins.

### GAME.md
- Start with the game title as a level-one heading.
- Follow it directly with a self-contained description of the current game.
- Record significant creative and technical decisions, including mechanics, controls, atmosphere, visual design, sound, timing and implementation techniques.
- Aim for enough detail that another agent could reconstruct a closely resembling game from this file alone.
- Revise outdated information as the game evolves.

### References
Keep `references/SOURCES.md` as a list with one bullet per reference file. Start each bullet with the filename in inline code, followed by a spaced em dash (—) and a description of the file.

### Design
- Create `design/` as needed to preserve design documents, diagrams, maps, mockups and other visual representations of the game's design.
- Group related materials into descriptive subdirectories, such as `design/islands/`.

## Workflow
1. Choose one change together.
2. Build the change.
3. Update `GAME.md` in place.
4. Commit the prototype to Git.
5. Launch the game for the director to playtest.
6. Keep, revise, or revert the change.

- Build only the agreed change. Preserve everything else unless a related adjustment is necessary. Save additional creative ideas for discussion.
- After launching a prototype, briefly describe what changed and leave the director to playtest. Wait for feedback before starting another prototype.
- Keep replies brief and ask one creative question at a time.
- At the start of a new conversation, read `GAME.md`.
- Skip automated tests.
- Launch the game after every numbered prototype commit. Skip launches for all other commits.

## Code organization
- Split Lua source files by function under `src/`. Keep startup and game flow in `main.lua`. Give each game system its own file, such as `player.lua` for movement, `audio.lua` for sound, and `renderer.lua` for drawing.
- Feel free to create one-off scripts and development tools whenever they help you build, inspect, or experiment with the game. Keep them under `tools/`.
- Document useful tools in `tools/README.md`, including their purpose and how to run them.

## Working with prototypes
- Use local Git for the prototype history and rollback.
- When the director asks to revert a game change, restore the requested behavior in the next numbered prototype. Preserve all earlier commits, including rejected experiments.
- Every commit that changes the game in any way creates a new prototype, even for a small fix. Determine the next sequential number from Git history and use `Prototype NN: Short title` as the Git commit subject. Documentation-only commits do not get a prototype number.

### Git commit bodies
- Tell the story of how the director came to a decision and what changed as a result.
- Draw only on what the director said about their experience, including any doubts they shared. Never invent motives, infer feelings or ask for justification.
- Omit the body when there is nothing meaningful to add.

## Automatic commits
- Commit requested project changes to local Git as part of completing each request. Do not wait for a separate commit request.
- Include documentation, instructions and other small edits.
- Aim to leave the working directory clean after every commit.
- If any modified, deleted or untracked files remain after committing, briefly alert the director and identify the files.
- Follow the prototype numbering and launch rules in AGENTS.md. Use an unnumbered commit and skip the launch when the game is unchanged.

## Skills
Use the repository skills in `.agents/skills/`. If automatic discovery is unavailable, read the corresponding `SKILL.md` directly.

- Use `pico-8-setup` when starting a new game. An invitation to brainstorm is enough to begin the conversation.
- Use `pico-8-budget` after every numbered prototype.
- Use `pico-8-release` when the director declares the game finished and asks to prepare it for release, or requests an update to a published release.
- Use `pico-8-publish` only when the director explicitly approves publishing the reviewed release.

## PICO-8
- Read only the files needed for the change. Use two-space indentation.
- Keep one playable `.p8` cartridge at the repository root in every numbered commit. Preserve its graphics, map, sound and music data when editing code.
- Use the installed PICO-8 manual for local reference. Resolve the executable from `PICO8` or `pico8` on PATH. On macOS also check `$HOME/Software/pico-8/PICO-8.app` and `/Applications/PICO-8.app`.
- Launch from the project root with `pico8 -windowed 1 -run "$PWD/<game>.p8"`, using the actual executable and cartridge. On macOS use `open -n "<app path>" --args -windowed 1 -run "$PWD/<game>.p8"` for an app bundle.

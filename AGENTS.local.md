# Halvhjerte

## Resource budget
- Use the `pico-8-budget` skill after every numbered prototype.
- Reuse the skill instructions while they remain current in context. For routine checks, run `.agents/skills/pico-8-budget/scripts/budget` from the project root and review its summary and changes since the previous report. Inspect detailed readings or script internals only when needed to investigate a warning, missing reading or failure, or to change the diagnostics.
- Run checks silently. Skip announcements about using the skill, progress updates about checks and routine results. Only alert the director when usage or its trend poses a concern. Use 80% as an early warning threshold.
- Keep alerts brief. Identify the affected resource, what is consuming it and why it matters. Discuss options with the director before changing the game to recover capacity.
- Label estimates and mark unavailable readings as unmeasured.
- Keep diagnostics out of the playable cartridge.

## Automatic commits
- Commit requested project changes to local Git as part of completing each request. Do not wait for a separate commit request.
- Include documentation, instructions and other small edits.
- Leave unrelated changes untouched.
- Follow the prototype numbering and launch rules in `AGENTS.md`. Use an unnumbered commit and skip the launch when the game is unchanged.

## References
- Keep `references/SOURCES.md` as a list with one bullet per reference file. Start each bullet with the filename in inline code, followed by a spaced em dash (—) and a description of the file.

# Halvhjerte

## Resource budget
- Check usage, capacity and remaining space for every resource after each numbered prototype.
- Keep routine results out of playtest announcements. Only alert the director when usage or its trend poses a concern. Use 80% as an early warning threshold.
- Keep alerts brief. Identify the affected resource, what is consuming it and why it matters. Discuss options with the director before changing the game to recover capacity.
- Label estimates and mark unavailable readings as unmeasured.
- Keep diagnostics out of the playable cartridge.

### What to measure
- **Code** — Run PICO-8’s `INFO` command on the cartridge with includes resolved. Check tokens, characters and compressed bytes.
- **Graphics and map** — Count occupied and reserved sprite slots and map cells. Distinguish saved assets from runtime allocations such as the generated sea. Count shared sprite and map memory only once.
- **Audio** — Count used and available sound effects and music patterns.
- **Performance** — Check Lua memory with `stat(0)` and CPU usage against the frame budget with `stat(1)` during play. Note observed peaks and the scene sampled.

## Automatic commits
- Commit requested project changes to local Git as part of completing each request. Do not wait for a separate commit request.
- Include documentation, instructions and other small edits.
- Leave unrelated changes untouched.
- Follow the prototype numbering and launch rules in `AGENTS.md`. Use an unnumbered commit and skip the launch when the game is unchanged.

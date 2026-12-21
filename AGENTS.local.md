# Halvhjerte

## Resource budget

After every numbered prototype, include a compact resource report in the playtest announcement. Show usage, capacity and remaining space for each resource.

- Code — Use PICO-8's INFO command on the cartridge with includes resolved to check tokens, characters and compressed bytes.
- Graphics and map — Count occupied and reserved sprite slots and map cells. Distinguish saved assets from runtime allocations such as the generated sea. Account for shared sprite and map memory without counting it twice.
- Audio — Count used and available sound effects and music patterns.
- Performance — Check Lua memory with stat(0) and CPU usage against the frame budget with stat(1) during play. Report observed peaks and the scene sampled.

Flag resources approaching or exceeding 80% usage. Briefly explain what is consuming the space and discuss options with the director before changing the game to recover capacity.

Label estimates and mark unavailable readings as unmeasured. Keep diagnostics out of the playable cartridge.

## Automatic commits

Whenever a director request results in changes to project files, commit those changes to local Git as part of completing the request. This includes documentation, instructions and other small edits. Do not wait for a separate commit request. Leave unrelated changes untouched.

Follow the prototype numbering and launch rules in AGENTS.md. Changes that leave the game unchanged get an unnumbered commit and no launch.

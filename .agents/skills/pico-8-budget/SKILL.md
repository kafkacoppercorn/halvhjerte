---
name: pico-8-budget
description: Check PICO-8 code, graphics, map, audio and runtime budgets after a numbered prototype or on request. Use for resource planning, independently of release preparation.
---

# PICO-8 budget

Run `.agents/skills/pico-8-budget/scripts/budget` from the directory containing one playable `.p8` file. Use `--full` for details. The script uses Python 3 and the installed PICO-8 executable. Set `PICO8` to the executable if needed. Run only on trusted local projects. Keep diagnostics outside the playable cartridge.

The default workflow saves a complete local report per numbered Git prototype in `reports/prototype-NN.json`. Reruns replace only that prototype’s report. Documentation commits do not advance the number. Uncommitted cartridge or included source changes produce a preview only. Incomplete readings and token overruns leave existing reports untouched.

Review warnings against the most recent earlier prototype with a matching report in Git history. The first report establishes a baseline. Investigate missing measurements before drawing conclusions.

## Communication

- Run checks silently. Skip skill announcements, progress updates about checks and routine results.
- Use 80% as an early warning threshold. Alert the director only when usage or its trend poses a concern.
- Keep alerts brief. Identify the affected resource, what is consuming it and why it matters.
- Label estimates and mark unavailable readings as unmeasured. Verify estimates near a limit with the original cartridge’s INFO display before making tradeoffs.
- Discuss options with the director before changing the game to recover capacity.

## Measurement details

- All 8,192 tokens are available to the game. The script measures an isolated INFO prefix, then subtracts its cost from the native total. If the combined copy exceeds the limit, PICO-8 prints the count before execution. Near the character limit the token-only copy may shorten comments and string contents. The original source stays intact.
- A separate headless export of the uninstrumented cartridge supplies character count, stored code bytes and saved assets. Older reports included diagnostic code in compressed size, so allow for a one-time change. If the ROM cannot fit, treat missing readings as unmeasured.
- Asset counts estimate occupancy from saved and sampled memory. Review blank reservations, dynamic writes and custom layouts in changed code. The shared bank defaults to graphics. Pass `--shared-map` if used for map rows 32–63. For mixed layouts, review the shared allocation manually.
- Keep game-specific setup in the scene file. Sample peaks describe those scenes only. Follow project instructions for commits.

## Reusing the skill

- Start with `scripts/budget --static` for code and saved assets only. It needs no Git history, scene file or particular source layout. Includes should be relative to the project root. Generated assets require runtime sampling.
- Use `scripts/budget --preview --scenes path/to/scenes.lua` for a full one-off reading without Git or report writes. Replace the bundled `scripts/scenes.lua` when moving the skill to another game. The default report workflow looks for `Prototype NN: Title` commits.
- Each scene group defines `budget_scenes()`. The runner calls the cart’s `_init()`, then that function. Set up representative states and call `budget_sample("name")` for six update/draw frames per state. Declare the names with `printh("budget expect name other_name")`. Optionally declare reserved sprites and map dimensions with `printh("budget reserve 128 16 8")`. Use the project’s actual values.
- Runtime instrumentation needs room in each temporary copy. Separate independent groups with a line containing `-- next probe`. In each group, use `-- omit path/to/module.lua` once per inactive include that can safely be skipped, including during startup. Omitted code affects sampled Lua memory. The static readings always include the entire game. If a group still exceeds the limit, the script prints the available readings, marks the group unmeasured and exits nonzero. Adjust the scene setup before reducing game features.

---
name: pico-8-budget
description: Check PICO-8 code, graphics, map, audio and runtime budgets after a numbered prototype or on request. Use for resource planning, independently of release preparation.
---

# PICO-8 budget

Run `.agents/skills/pico-8-budget/scripts/budget` from the project root. Use `--full` for details. The script runs the trusted local cartridge in temporary headless copies and saves one local report per numbered Git prototype in `reports/prototype-NN.json`. Reruns replace only that prototype’s report. Documentation commits do not advance the number. Uncommitted cartridge or source changes produce a preview only.

Review warnings against the most recent earlier prototype with a matching report in Git history. The first report establishes a baseline. Investigate missing measurements before drawing conclusions.

- Keep routine results private. Flag material trends or capacity risks briefly. Verify estimates near a limit with the original cartridge’s INFO display before making tradeoffs.
- INFO counts include an isolated probe. Subtract its baseline for tokens and characters. Treat compressed size as an estimate including the probe.
- Asset counts estimate occupancy from saved and sampled memory. Review blank reservations, dynamic writes and custom layouts in changed code. The shared bank defaults to graphics. Pass `--shared-map` if used for map rows 32–63. For mixed layouts, review the shared allocation manually.
- Update `scripts/scenes.lua` when game flow or reservations change. Keep game-specific setup there. Sample peaks describe those scenes only. For another project replace the scene setup before running.
- Keep diagnostics outside the playable cartridge. Follow project instructions for announcements and commits.

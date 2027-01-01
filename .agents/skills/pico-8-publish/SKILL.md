---
name: pico-8-publish
description: Publish an explicitly approved local PICO-8 release to GitHub Pages and tag the reviewed prototype after verifying the live site.
---

# Publish a reviewed release

1. Confirm the director has explicitly approved the exact local build, changelog and publication. If the contents changed, return to local review. Never rebuild, force-push, move a release tag or push the development branch as part of this workflow.
2. Check `git remote -v` and confirm the intended public game repository with matching GitHub fetch and push URLs. Inspect the four outputs under `build/release/`. Run `.agents/skills/pico-8-publish/scripts/publish --check`. The prototype recorded in the changelog must already be on the remote main branch. Resolve missing commits or conflicting tags with the director before publication.
3. Run `.agents/skills/pico-8-publish/scripts/publish`. It deploys only the contents of `build/release/gh-pages/` through a temporary worktree, verifies the live page, then creates and pushes the annotated `r<number>` tag on the reviewed prototype commit. It reuses matching tags and Pages commits on retry. For first-time Pages setup select **Settings → Pages → Deploy from a branch → gh-pages → / (root) → Save** if needed. Verification waits up to ten minutes.
4. Share the verified Pages URL, the published tag and links to the local changelog, cartridge and ZIP. The director creates the GitHub Release and uploads the files personally. Do not create or edit GitHub Releases or upload assets. If any step fails, report what succeeded and resume from the incomplete step without moving tags.

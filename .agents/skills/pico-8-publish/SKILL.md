---
name: pico-8-publish
description: Publish an explicitly approved local PICO-8 release to GitHub Pages and GitHub Releases with a prototype tag, changelog and downloads.
---

# Publish a reviewed release

1. Confirm the director has explicitly approved the exact local build, changelog and publication. If the contents changed, return to local review. Never rebuild, force-push, move a release tag or push the development branch as part of this workflow.
2. Check `git remote -v` and confirm the intended public game repository with matching GitHub fetch and push URLs. Inspect the four outputs under `build/release/`. Run `.agents/skills/pico-8-publish/scripts/publish --check`. The prototype recorded in the changelog must already be on the remote main branch. Resolve missing commits or conflicting tags with the director before publication.
3. Check access to GitHub Releases through an authenticated GitHub CLI or browser. Use the reviewed tag, repository and filenames throughout. If a release already exists for that tag, compare its notes and downloads. Reuse an exact match. Stop on differences instead of overwriting published files.
4. Run `.agents/skills/pico-8-publish/scripts/publish`. It deploys only the contents of `build/release/gh-pages/` through a temporary worktree, verifies the live page, then creates and pushes the annotated `r<number>` tag on the reviewed prototype commit. It reuses matching tags and Pages commits on retry. For first-time Pages setup select **Settings → Pages → Deploy from a branch → gh-pages → / (root) → Save** if needed. Verification waits up to ten minutes.
5. Create the GitHub Release against the existing tag. Use the changelog heading without the Markdown prefix for the title and the complete `CHANGELOG.md` as its description. Attach exactly the reviewed cartridge and web ZIP. With GitHub CLI, substitute the actual values and run from `build/release/`.

   ```sh
   gh release create "$tag" "$basename.p8.png" "$basename.zip" --repo "$repo" --verify-tag --title "$title" --notes-file CHANGELOG.md
   ```

   If the CLI is unavailable, use GitHub’s Releases page with the same tag, title, notes and files. If a previous upload left a draft, check it and complete only the missing steps. Never create a second release or retag HEAD.
6. Verify the public release, tag target, description and both downloads against the approved files. Share the GitHub Release and verified Pages URLs. If any step fails, report what succeeded, preserve published history and resume from the incomplete step.

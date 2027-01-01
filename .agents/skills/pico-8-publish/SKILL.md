---
name: pico-8-publish
description: Publish an explicitly approved local PICO-8 release to the game repository’s gh-pages branch and verify the live site.
---

# Publish a reviewed release

1. Confirm the director has explicitly authorized publication of this exact build. If the contents changed since review, return to local review. Publishing never implies permission to push the development branch.
2. Check `git remote -v` and the contents of `build/release/gh-pages/`. Publish only the contents of that folder. Keep the cartridge and ZIP outside the deployment. Confirm that `origin` points to the intended public game repository on GitHub, with matching SSH or HTTPS fetch and push URLs. Stop if the target is missing, ambiguous or still points at the template.
3. From the project root run `.agents/skills/pico-8-publish/scripts/publish`. It publishes the reviewed files to `gh-pages` through a temporary worktree. Leave the development checkout in place. Never rebuild or force-push here.
4. On first publication, once the branch exists, guide the director to **Settings → Pages → Deploy from a branch → gh-pages → / (root) → Save**. The script waits up to ten minutes. If verification times out, check Pages settings and deployment status. Rerunning for the same unchanged release reuses the remote commit.
5. Share the verified public URL. If only the push succeeded, report that separately and explain what remains unverified.

<!-- pico-8-agent-template: starter -->
# PICO-8 Agent Template

This template pairs you with a coding agent to make a small [PICO-8](https://www.lexaloffle.com/pico-8.php) game, one playable change at a time. You direct the game by playing it. The agent handles implementation and keeps each numbered prototype in Git.

The finished game comes with a playable history. [Explore all 60 prototypes of Forsaken](https://kafkacoppercorn.github.io/forsaken/) to see how a maze became a cathedral.

## Start a game

1. Choose **Use this template → Create a new repository** on GitHub. Copy the default branch only. Clone your new repository and open its root in Codex.
2. Tell the agent what you have in mind. A single sentence is enough.

   > I have an idea for a game. You're the last lighthouse keeper, and the light keeps moving.

3. Explore the idea together. When you're ready, say **Let's build the first prototype.**

The agent records the idea in `GAME.md`, creates the cartridge and opens the first build for you. Setup removes this starter README from your copy. You'll write your game's own introduction together at release time.

## The playtest loop

Ask for one change. The agent builds it, commits it and launches PICO-8. Play it, then keep it, refine it or go back. Even a reversal becomes a new prototype, so you can always revisit the experiment.

Before you leave, say **Write down where we went today.** Next time, ask **Where did we go last time?** The agent reads back the short recap you requested.

## Three skills travel with your game

The [collaboration guide](AGENTS.md) stays in the project. Each skill lives in the repository with its own tools. No personal skill installation is required.

| When you say… | What happens |
| --- | --- |
| “Let's make a game.” | [Setup](.agents/skills/pico-8-setup/SKILL.md) begins the conversation and waits for your go-ahead to build. |
| “The game is finished. Prepare it for release.” | [Release](.agents/skills/pico-8-release/SKILL.md) guides the cover, title font, prototype retrospective, licensing and README, then builds an offline archive for review. |
| “Publish this release.” | [Publish](.agents/skills/pico-8-publish/SKILL.md) sends the reviewed files to `gh-pages` and verifies the live site. |

## What you'll need

- **Development** — Codex, Git with a configured author, and PICO-8. If the agent can't find your installation, set `PICO8` to the executable path.
- **Local release** — Python 3.8+, tar, and the complete Git history. Keep one root cartridge per numbered commit. The approved cover, local font and license travel with the source. Open `build/release/index.html` to play.
- **Optional publishing** — A public GitHub repository with push access to `origin`. After the first publication, select **Settings → Pages → Deploy from a branch → gh-pages → / (root)** and save. Publishing leaves your development branch alone.

You can keep the entire project local. GitHub is only needed for the hosted workflow.

## License

This template is released under the [MIT License](LICENSE). You are free to use it to create personal, open-source or commercial games. Your original game code and assets can be licensed independently.

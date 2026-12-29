# Commands

Run from the repository root.

| Command | Result |
| --- | --- |
| `./commands/setup.sh` | Installs Manim and LaTeX (Ubuntu/Debian) |
| `./commands/test.sh` | Renders test scenes to check the installation |
| `./commands/delete-branches.sh` | Lists merged `claude/*` branches; `--yes` deletes them |
| `./commands/render.sh <project>` | 1080p, the default |
| `./commands/render.sh <project> l` | 480p, drafts only |
| `./commands/render.sh <project> m` | 720p, drafts only |
| `./commands/render.sh <project> k` | 4K |

Videos are saved in `media/<project>/`.

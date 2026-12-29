# manim-animations

Animations made with [Manim Community](https://www.manim.community/).

## Structure

| Folder | Contents |
| --- | --- |
| `projects/` | One folder per animation |
| `common/` | Code and styles shared by more than one project |
| `commands/` | Scripts and rendering guide |
| `tests/` | Scenes that check Manim and LaTeX |
| `fonts/` | Font files (`.ttf`, `.otf`) |
| `.claude/skills/` | Claude Code skills for Manim, Motion Canvas and Remotion |

## Installation

On Ubuntu or Debian, this installs Manim, its system libraries and LaTeX:

```bash
./commands/setup.sh
```

Check the installation:

```bash
./commands/test.sh
```

For other systems, see the
[installation guide](https://docs.manim.community/en/stable/installation.html).

## New project

```bash
cp -r projects/_template projects/project-name
```

```bash
./commands/render.sh project-name
```

## Projects

| Project | Description |
| --- | --- |
| [`_template`](projects/_template) | Starting point for new projects |
| [`binomial-theorem`](projects/binomial-theorem) | The binomial theorem written on screen |

## Third-party content

`.claude/skills/remotion-best-practices/` is copied from
[remotion-dev/skills](https://github.com/remotion-dev/skills) (commit `f5a5c35`).
Remotion has its own [license](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md):
larger companies need a paid license.

## Before pushing files

This repository is public. Do not include passwords, keys, client material or
fonts whose license does not allow redistribution.

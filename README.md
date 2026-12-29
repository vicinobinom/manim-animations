# manim-animations

Animations made with [Manim Community](https://www.manim.community/).

## Structure

| Folder | Contents |
| --- | --- |
| `projects/` | One folder per animation |
| `common/` | Code and styles shared by more than one project |
| `commands/` | Scripts and rendering guide |
| `fonts/` | Font files (`.ttf`, `.otf`) |

## Installation

Manim needs the Cairo and Pango system libraries. See the
[installation guide](https://docs.manim.community/en/stable/installation.html).

```bash
pip install -r requirements.txt
```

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

## Before pushing files

This repository is public. Do not include passwords, keys, client material or
fonts whose license does not allow redistribution.

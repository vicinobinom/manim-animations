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

## Naming

Files, folders and projects are named in kebab-case: lowercase letters and
digits, words separated by hyphens, such as `binomial-theorem`.
`./commands/test.sh` fails on any other name.

Exceptions:

- `README.md`, `CLAUDE.md`, `SKILL.md` and `__init__.py`.
- Imported Python modules and packages use snake_case, because a hyphen is not
  valid in an import statement.
- Python identifiers follow [PEP 8](https://peps.python.org/pep-0008/).
- `.claude/skills/remotion-best-practices/` keeps its original names.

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
cp -r projects/template projects/project-name
```

```bash
./commands/render.sh project-name
```

## Projects

| Project | Description |
| --- | --- |
| [`template`](projects/template) | Starting point for new projects |

## Third-party content

`.claude/skills/remotion-best-practices/` is copied from
[remotion-dev/remotion](https://github.com/remotion-dev/remotion)
(`packages/skills`, commit `44da443`), with nested `SKILL.md` files renamed to
`REFERENCE.md` and two relative links fixed in
`remotion-markup/remotion-maps/techniques/static-map/TECHNIQUE.md`.
Remotion has its own [license](https://github.com/remotion-dev/remotion/blob/main/LICENSE.md):
larger companies need a paid license.

## Before pushing files

This repository is public. Do not include passwords, keys, client material or
fonts whose license does not allow redistribution.

---
name: manim
description: Create or edit mathematical animations in Python with Manim Community, in the style of the 3Blue1Brown channel. Use for any Manim scene in this repository.
---

# Manim Community

This repository uses Manim Community (`manim`), not ManimGL (`manimgl`), which
is the version 3Blue1Brown uses. Do not copy ManimGL code without porting it.

- Library: <https://github.com/ManimCommunity/manim>
- Documentation: <https://docs.manim.community/>

## Workflow

1. Copy `projects/_template` to `projects/<name>`.
2. Write the scenes in `projects/<name>/scene.py`. Put shared code in `common/`.
3. Render with `./commands/render.sh <name>` (1080p). Deliver only `h` or `k`;
   `l` is for quick drafts.
4. Extract frames and inspect them before reporting that a scene works.

## Style (3Blue1Brown as the model)

- Dark background and few colors. Keep one color per mathematical object
  across formulas and figures.
- Show the picture or a concrete case before the general formula.
- Introduce one idea at a time and pause (`self.wait()`) after each.
- Prefer `Transform` and `TransformMatchingTex` to replacing objects abruptly,
  so the viewer can follow what changed.
- Use `ValueTracker` with `always_redraw` for quantities that vary continuously.

## Example

`MathTex` requires LaTeX, which `./commands/setup.sh` installs; `Text` does not.

```python
from manim import BLUE, YELLOW, Axes, Create, Dot, Scene, ValueTracker, always_redraw


class Parabola(Scene):
    def construct(self):
        axes = Axes(x_range=[-3, 3], y_range=[0, 9])
        graph = axes.plot(lambda x: x**2, color=BLUE)
        x = ValueTracker(-2)
        point = always_redraw(
            lambda: Dot(axes.c2p(x.get_value(), x.get_value() ** 2), color=YELLOW)
        )
        self.play(Create(axes))
        self.play(Create(graph))
        self.add(point)
        self.play(x.animate.set_value(2), run_time=3)
        self.wait()
```

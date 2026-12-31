---
name: motion-canvas
description: Create or edit code-driven animations in TypeScript with Motion Canvas. Use for any Motion Canvas project in this repository.
---

# Motion Canvas

- Library: <https://github.com/motion-canvas/motion-canvas>
- Documentation: <https://motioncanvas.io/docs/>

## Setup

Each project is a separate Node package in `projects/<name>/`, created with
`npm init @motion-canvas@latest`. `commands/render.sh` does not apply: run
`npm start` in the project folder and render from the browser editor.
Do not commit `node_modules/` or `output/`.

## Model

- A scene is a generator function passed to `makeScene2D`.
- `yield*` runs an animation and waits for it to end.
- `all(...)` runs animations in parallel; `waitFor(seconds)` pauses.
- Use `createRef` to animate a node after adding it to the view.

## Example

```tsx
import {Circle, makeScene2D} from '@motion-canvas/2d';
import {all, createRef, waitFor} from '@motion-canvas/core';

export default makeScene2D(function* (view) {
  const circle = createRef<Circle>();
  view.add(<Circle ref={circle} size={160} fill="#58c4dd" />);

  yield* all(circle().position.x(300, 1), circle().scale(1.5, 1));
  yield* waitFor(0.5);
});
```

# Configuring the nose

[Tutorials](index.md)

The panel has three rows: **Nose Middle**, **Nose Left**, **Nose Right**. Each takes a texture,
a node, or both.

## A. Three textures (simplest)
1. Drop the front texture on `Nose/Visual`.
2. Drag the left texture onto the picker under **Nose Left**.
3. Drag the right texture onto the picker under **Nose Right**.

Nose Middle can stay empty: it then shows the texture already on `Nose/Visual`.

## B. Separate nodes (Sprite2D or Polygon2D)
1. Add `Left` and `Right` nodes **under `Nose`**, as siblings of `Visual`.
2. Press **Choose node...** under Nose Left and pick `Left`; repeat for Right.

The switcher shows one and hides the others. Use this when each view needs its own offset or shape.

## Test it
Drag the pad fully left, centre, then fully right. You should see left, middle and right.

![Expected result](../images/nose-switching.png)

## Rules
- An empty or broken side view shows Nose Middle; the Scene dock warning says why.
- A rig with no nose setup is left untouched.
- **Clear** empties a row. Ctrl+Z undoes any change.
- While Preview is on, the switcher controls the visibility of these nodes. Untick it to edit them.
  With Preview off, all nodes show as you authored them.

See [HeadNoseConfig](../api/classes/HeadNoseConfig.md).

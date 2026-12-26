# Overview

[Home](index.md)

| Feature | Where |
|---|---|
| Perspective X/Y posing with smoothing | [HeadRig2D](api/classes/HeadRig2D.md) |
| Per-part left, right, up and down poses | [HeadPart](api/classes/HeadPart.md) |
| Layout sliders (eye, brow, ear, nose, mouth) | Face Builder panel |
| Nose Middle / Left / Right with automatic switching | [HeadNoseConfig](api/classes/HeadNoseConfig.md) |
| One-click hierarchy | [HeadRigScaffolder](api/classes/HeadRigScaffolder.md) |

**Face Builder** in these pages means the panel the plugin adds to the Inspector when a
`HeadRig2D` is selected.

## How the parts work together
Each `HeadPart` points at a child node and holds four poses. Every frame the rig eases towards
your X/Y, mixes each part's poses, adds the layout sliders and writes the result to the node.
The same eased X decides the orientation, which decides the nose view.

## Limits
- Deformation is per node: offset, rotation and scale. Polygon vertices are not edited.
- The default poses only offset. Add rotation or scale to a part's poses for foreshortening.
- There is no full profile view; the widest views are the three-quarter ones.
- Only the nose switches artwork by orientation.

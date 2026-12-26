# Architecture

[Home](index.md) · [Modules](api/index.md#modules)

```mermaid
flowchart TD
  P[plugin.gd] --> I[head_rig_inspector.gd]
  I -->|undoable edits| R[HeadRig2D]
  I --> X[XYPads]
  I --> S[HeadRigScaffolder]
  R --> C[HeadPerspectiveController]
  C --> HP[HeadPart / HeadPerspectiveWeight]
  R --> N[HeadNoseSwitcher]
  N --> NC[HeadNoseConfig / HeadNoseView]
```

## Responsibilities
| Piece | Does | Does not |
|---|---|---|
| Resources (`HeadPart`, `HeadPerspectiveWeight`, `HeadNoseView`, `HeadNoseConfig`) | Store data that is saved with the scene | Touch nodes |
| `HeadPerspectiveController` | Smoothing, orientation, pose mixing | Touch nodes |
| `HeadRig2D` | Owns settings, writes transforms | Know how nose views are applied |
| `HeadNoseSwitcher` | Nose visibility and textures | Move anything |
| Inspector | UI and undo | Pose maths |

## Per-frame flow
1. `_process` calls `controller.step(target, delta, speed)`.
2. `_update_orientation` resolves front, left or right from the eased X, with hysteresis.
3. `apply` sets `rest + pose + adjustment` on each part node.
4. `HeadNoseSwitcher.apply` writes visibility and texture only where they differ.

## Rest transforms and saving
The first time a node is posed its transform is stored as "rest". Poses are always computed from
rest, so they do not accumulate. Before the editor saves, `reset()` restores rest transforms and
nose visibility and textures; after saving they are applied again. Scene files therefore hold the
character as you built it.

## Design decisions
- Nose switching follows **Perspective X**, the only value that describes turning left or right.
  Rotating the rig node is an in-plane roll and does not change the side of the nose you see.
- Orientation uses the eased value, so the artwork changes when the movement gets there.
- Nose views are children of the `Nose` part, so they inherit its position, rotation and scale.
- `_process` runs each frame, as in 1.0.

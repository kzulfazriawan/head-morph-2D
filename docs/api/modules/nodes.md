# Module: Nodes (`src/nodes/`)

[API index](../index.md)

The rig node and its helpers.

- [HeadRig2D](../classes/HeadRig2D.md): The node you add to a character. It holds the parts, the perspective target, layout adjustments and nose setup, and poses the child nodes every frame.
- [HeadPerspectiveController](../classes/HeadPerspectiveController.md): The maths: smoothing, orientation with hysteresis, and pose mixing.
- [HeadNoseSwitcher](../classes/HeadNoseSwitcher.md): Shows one nose view and records what it changed so it can be undone.

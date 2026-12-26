# API reference

[Documentation home](../index.md)

## Classes and objects

- [HeadRig2D](classes/HeadRig2D.md): The node you add to a character. It holds the parts, the perspective target, layout adjustments and nose setup, and poses the child nodes every frame.
- [HeadPart](classes/HeadPart.md): One posable part (head, eye, eyebrow, ear, nose, mouth, or your own).
- [HeadPerspectiveWeight](classes/HeadPerspectiveWeight.md): A change from the rest transform: offset, rotation and scale.
- [HeadPerspectiveController](classes/HeadPerspectiveController.md): The maths: smoothing, orientation with hysteresis, and pose mixing.
- [HeadNoseView](classes/HeadNoseView.md): One nose look: a node to show, a texture to use, or both.
- [HeadNoseConfig](classes/HeadNoseConfig.md): The three nose views of a character.
- [HeadNoseSwitcher](classes/HeadNoseSwitcher.md): Shows one nose view and records what it changed so it can be undone.
- [HeadRigScaffolder](classes/HeadRigScaffolder.md): Creates the standard nine-part hierarchy and starting poses.
- [XYPads](classes/XYPads.md): Draggable two-axis pad used for Perspective X and Y.
- [HeadRigInspector](classes/HeadRigInspector.md): The Face Builder panel shown above the Inspector properties of a HeadRig2D. The script has no `class_name`; plugin.gd preloads it.
- [HeadRigPlugin](classes/HeadRigPlugin.md): Entry point listed in plugin.cfg. The script has no `class_name`; "HeadRigPlugin" is only the name of this page.

## Modules

- [Plugin entry](modules/plugin.md)
- [Components (`src/components/`)](modules/components.md)
- [Editors (`src/editors/`)](modules/editors.md)
- [Nodes (`src/nodes/`)](modules/nodes.md)
- [Resources (`src/resources/`)](modules/resources.md)

## Member indexes

- [Methods](methods.md)
- [Properties and constants](properties.md)
- [Signals](signals.md)
- [Enums](enums.md)

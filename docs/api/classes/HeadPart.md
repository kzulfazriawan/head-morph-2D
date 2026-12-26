# HeadPart

[API index](../index.md) · [Module: components](../modules/components.md)

- **Source:** `src/components/head_part.gd`
- **Extends:** `Resource`
- **Purpose:** One posable part (head, eye, eyebrow, ear, nose, mouth, or your own).
- **Depends on:** HeadPerspectiveWeight

**Members:** [id](#id), [node_path](#node_path), [offset_left](#offset_left), [offset_right](#offset_right), [offset_up](#offset_up), [offset_down](#offset_down)

## id

```gdscript
@export var id: StringName
```

Name of the part. Selects the layout adjustment.

- **Kind:** property
- **Type:** `StringName`
- **Default:** `empty`

```gdscript
part.id = &"nose"
```

## node_path

```gdscript
@export var node_path: NodePath
```

Path from the rig to a Node2D.

- **Kind:** property
- **Type:** `NodePath`
- **Default:** `empty`

```gdscript
part.node_path = ^"Nose"
```

## offset_left

```gdscript
@export var offset_left: HeadPerspectiveWeight
```

Pose change at X = -1. Null means no change.

- **Kind:** property
- **Type:** `HeadPerspectiveWeight`
- **Default:** `null`
- **Related:** HeadPerspectiveController.eval()

```gdscript
part.offset_left = HeadPerspectiveWeight.start(Vector2(10, 0))
```

## offset_right

```gdscript
@export var offset_right: HeadPerspectiveWeight
```

Pose change at X = 1. Null means no change.

- **Kind:** property
- **Type:** `HeadPerspectiveWeight`
- **Default:** `null`
- **Related:** HeadPerspectiveController.eval()

```gdscript
part.offset_right = HeadPerspectiveWeight.start(Vector2(10, 0))
```

## offset_up

```gdscript
@export var offset_up: HeadPerspectiveWeight
```

Pose change at Y = 1. Null means no change.

- **Kind:** property
- **Type:** `HeadPerspectiveWeight`
- **Default:** `null`
- **Related:** HeadPerspectiveController.eval()

```gdscript
part.offset_up = HeadPerspectiveWeight.start(Vector2(10, 0))
```

## offset_down

```gdscript
@export var offset_down: HeadPerspectiveWeight
```

Pose change at Y = -1. Null means no change.

- **Kind:** property
- **Type:** `HeadPerspectiveWeight`
- **Default:** `null`
- **Related:** HeadPerspectiveController.eval()

```gdscript
part.offset_down = HeadPerspectiveWeight.start(Vector2(10, 0))
```

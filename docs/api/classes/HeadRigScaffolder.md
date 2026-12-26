# HeadRigScaffolder

[API index](../index.md) · [Module: components](../modules/components.md)

- **Source:** `src/components/head_rig_scaffolder.gd`
- **Extends:** `RefCounted`
- **Purpose:** Creates the standard seven-part hierarchy and starting poses.
- **Depends on:** HeadRig2D, HeadPart, HeadPerspectiveWeight

**Members:** [SCAFFOLD](#scaffold), [construct](#construct), [_find_part](#_find_part), [_build_path](#_build_path), [_move_under](#_move_under), [_dress](#_dress)

## SCAFFOLD

```gdscript
const SCAFFOLD: Array
```

Rows of [id, path, position, shift at X edge, shift at Y edge].

- **Kind:** constant
- **Type:** `Array`
- **Default:** `7 rows`

```gdscript
for row in HeadRigScaffolder.SCAFFOLD: print(row[0])
```

## construct

```gdscript
static func construct(rig: HeadRig2D, owner: Node) -> void
```

Creates missing nodes and parts. Existing parts, poses and nodes are kept. Moves the stray eye and eyebrow nodes that version 1.0 created.

- **Kind:** method
- **Parameters:** `rig` (`HeadRig2D`): rig to fill; `owner` (`Node`): edited scene root, so new nodes are saved
- **Returns:** `void`
- **Notes:** Not undoable with Ctrl+Z.

```gdscript
HeadRigScaffolder.construct(rig, get_tree().edited_scene_root)
```

## _find_part

```gdscript
static func _find_part(list: Array[HeadPart], id: StringName) -> HeadPart
```

Private.

- **Kind:** method (private)
- **Parameters:** `list` (`Array[HeadPart]`): parts; `id` (`StringName`): id
- **Returns:** `HeadPart or null`

```gdscript
# internal
```

## _build_path

```gdscript
static func _build_path(rig: HeadRig2D, owner: Node, path: String, position: Vector2) -> void
```

Private. Creates the missing nodes along a path.

- **Kind:** method (private)
- **Parameters:** `rig` (`HeadRig2D`): rig; `owner` (`Node`): scene owner; `path` (`String`): e.g. Eyes/LeftEye; `position` (`Vector2`): leaf position
- **Returns:** `void`

```gdscript
# internal
```

## _move_under

```gdscript
static func _move_under(node: Node2D, parent: Node2D) -> void
```

Private. Reparents, keeping transform and owners.

- **Kind:** method (private)
- **Parameters:** `node` (`Node2D`): node to move; `parent` (`Node2D`): new parent
- **Returns:** `void`

```gdscript
# internal
```

## _dress

```gdscript
static func _dress(node: Node2D, owner: Node, position: Vector2) -> void
```

Private. Positions a part node and adds an empty Visual sprite.

- **Kind:** method (private)
- **Parameters:** `node` (`Node2D`): part node; `owner` (`Node`): scene owner; `position` (`Vector2`): position
- **Returns:** `void`

```gdscript
# internal
```

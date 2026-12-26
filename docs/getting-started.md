# Getting started

[Home](index.md)

This plugin adds `HeadRig2D`, a node that poses a 2D face from two values, **Perspective X**
(left/right) and **Perspective Y** (down/up). It targets **Godot 4.8** and is written in GDScript.

## Setup
1. [Install and enable](installation.md) the plugin.
2. Create a 2D scene and add a **HeadRig2D** node.
3. With it selected, press **Create hierarchy** at the top of the Inspector.
4. Give each `Visual` sprite a texture.
5. Drag the **Perspective X / Y** pad.

## From a script
```gdscript
@onready var rig: HeadRig2D = $Character

func look_left() -> void:
	rig.perspective_x = -0.8

func _ready() -> void:
	rig.orientation_changed.connect(func(o: int) -> void: print("orientation ", o))
```

Next: [Creating a character](tutorials/creating-a-character.md).

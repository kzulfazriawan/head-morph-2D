@tool
extends EditorPlugin

const Inspector: GDScript = preload('src/editors/head_rig_inspector.gd')

## Kept so that it can be removed when the plugin is disabled.
var _inspector: EditorInspectorPlugin

func _enter_tree() -> void:
	_inspector = Inspector.new()
	_inspector.undo = get_undo_redo()
	add_inspector_plugin(_inspector)

func _exit_tree() -> void:
	remove_inspector_plugin(_inspector)

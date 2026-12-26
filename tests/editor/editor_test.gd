@tool
extends EditorPlugin
## Drives a real editor session. tests/run_tests.sh --editor installs this as a
## temporary plugin next to the plugin under test. It does nothing on its own.

const SCENE := "res://editor_test_character.tscn"
var _passed := 0
var _failed := 0


func _enter_tree() -> void:
	if FileAccess.file_exists("res://run_editor_test"):
		_run.call_deferred()


func check(ok: bool, what: String) -> void:
	print(("  ok    " if ok else "  FAIL  ") + what)
	if ok:
		_passed += 1
	else:
		_failed += 1


func wait(seconds: float = 0.4) -> void:
	await get_tree().create_timer(seconds).timeout


func find(node: Node, matches: Callable, into: Array) -> Array:
	if matches.call(node):
		into.append(node)
	for child: Node in node.get_children(true):
		find(child, matches, into)
	return into


func in_inspector(matches: Callable) -> Array:
	return find(EditorInterface.get_inspector(), matches, [])


func button(text: String) -> Button:
	var found := in_inspector(func(n: Node) -> bool: return n is Button and n.text == text)
	return found[0] if not found.is_empty() else null


func key(code: Key, ctrl: bool, shift: bool = false) -> void:
	var event := InputEventKey.new()
	event.keycode = code
	event.physical_keycode = code
	event.ctrl_pressed = ctrl
	event.shift_pressed = shift
	event.pressed = true
	Input.parse_input_event(event)


func _build_scene() -> void:
	var rig := HeadRig2D.new()
	rig.name = "Character"
	rig.controller_speed = 0.0
	var packed := PackedScene.new()
	packed.pack(rig)
	ResourceSaver.save(packed, SCENE)
	rig.free()


func _saved_position(node_name: String) -> String:
	var lines := FileAccess.get_file_as_string(SCENE).split("\n")
	var inside := false
	for line: String in lines:
		if line.begins_with("[node "):
			inside = line.contains('name="%s"' % node_name)
		elif inside and line.begins_with("position = "):
			return line.trim_prefix("position = ")
	return "(default)"


func _run() -> void:
	while EditorInterface.get_resource_filesystem().is_scanning():
		await wait()
	_build_scene()
	EditorInterface.open_scene_from_path(SCENE)
	await wait(1.5)
	var rig: HeadRig2D = EditorInterface.get_edited_scene_root()
	EditorInterface.get_selection().add_node(rig)
	EditorInterface.edit_node(rig)
	await wait(1.0)

	print("inspector panel")
	check(button("Create hierarchy") != null, "Create hierarchy button")
	button("Create hierarchy").pressed.emit()
	await wait(1.0)
	var pads := in_inspector(func(n: Node) -> bool: return n is XYPads)
	check(pads.size() == 1, "perspective pad is in the inspector")
	var labels := in_inspector(func(n: Node) -> bool: return n is Label and n.text.begins_with("Nose "))
	check(labels.size() == 3, "Nose Middle, Left and Right rows")
	var sliders := in_inspector(func(n: Node) -> bool: return n is EditorSpinSlider and n.label == "Eyes Y")
	check(sliders.size() == 1 and button("Reset face layout") != null, "layout sliders and reset button")

	var ears := in_inspector(func(n: Node) -> bool: return n is EditorSpinSlider and n.label.begins_with("Ears "))
	check(ears.size() == 2, "ear sliders are in the panel")
	check(rig.get_node_or_null("Ear/LeftEar") != null, "Create hierarchy made the ears")
	ears[0].value = 9.0
	await wait()
	check(rig.get_node("Ear/RightEar").position.is_equal_approx(Vector2(38, 5)), "ear slider moves the ear")
	button("Reset face layout").pressed.emit()
	await wait()
	check(rig.adjustment_ear_spacing == 0.0, "reset includes ears")

	print("perspective pad")
	var pad: XYPads = pads[0]
	pad.picked.emit(Vector2(1.0, 0.5))
	await wait()
	check(rig.perspective_x == 1.0 and rig.perspective_y == 0.5, "pad sets X and Y")
	check(rig.get_node("Nose").position.is_equal_approx(Vector2(15, 18)), "nose moves on screen")
	check(rig.get_node("Eyes/LeftEye").position.is_equal_approx(Vector2(-10, -5)), "eye moves on screen")
	key(KEY_Z, true)
	await wait()
	check(rig.perspective_x == 0.0 and rig.perspective_y == 0.0, "Ctrl+Z undoes both axes")
	check(pad.value == Vector2.ZERO, "pad follows undo")
	key(KEY_Z, true, true)
	await wait()
	check(rig.perspective_x == 1.0 and pad.value == Vector2(1.0, 0.5), "redo restores, pad follows")

	print("layout slider")
	var slider: EditorSpinSlider = sliders[0]
	slider.value = 12.0
	await wait()
	check(rig.adjustment_eye_height == 12.0, "slider writes the property")
	button("Reset face layout").pressed.emit()
	await wait()
	check(rig.adjustment_eye_height == 0.0 and slider.value == 0.0, "reset returns it")

	print("nose rows")
	var pickers := in_inspector(func(n: Node) -> bool: return n is EditorResourcePicker and n.base_type == "Texture2D" and n.get_parent() is VBoxContainer and n.get_parent().get_child(0) is Label and n.get_parent().get_child(0).text.begins_with("Nose "))
	check(pickers.size() == 3, "three texture pickers")
	var texture := PlaceholderTexture2D.new()
	pickers[1].resource_changed.emit(texture)
	await wait()
	check(rig.nose_config != null and rig.nose_config.left.texture == texture, "picker creates config and left view")
	check(rig.get_node("Nose/Visual").texture == null, "left texture not shown while facing right")
	pad.picked.emit(Vector2(-1.0, 0.0))
	await wait()
	check(rig.get_node("Nose/Visual").texture == texture, "left texture shown when facing left")
	key(KEY_Z, true)
	key(KEY_Z, true)
	await wait()
	check(rig.nose_config == null, "undo removes the config")
	key(KEY_Z, true, true)
	key(KEY_Z, true, true)
	await wait()
	check(rig.nose_config != null and rig.perspective_x == -1.0, "redo brings it back")

	var right := Sprite2D.new()
	right.name = "Right"
	rig.get_node("Nose").add_child(right)
	right.owner = rig
	var choose := button("Choose node...")
	check(choose != null, "node chooser button")
	var helper: EditorInspectorPlugin = load("res://addons/test/src/editors/head_rig_inspector.gd").new()
	helper.undo = get_undo_redo()
	helper._pick_nose_node(rig, &"right", NodePath("Nose/Right"))
	await wait()
	check(rig.nose_config.right != null and rig.nose_config.right.node_path == ^"Nose/Right", "node assigned relative to rig")
	for node: Node in in_inspector(func(n: Node) -> bool: return n is Button and (n.text.begins_with("Node:") or n.text.begins_with("Choose"))):
		print("    button: ", node.text)
	check(button("Node: Nose/Right") != null, "panel shows the assigned node")

	print("mouse and node dialog")
	var live: XYPads = in_inspector(func(n: Node) -> bool: return n is XYPads)[0]
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	click.position = live.size * Vector2(0.75, 0.25)
	live._gui_input(click)
	await wait()
	check(Vector2(rig.perspective_x, rig.perspective_y).is_equal_approx(Vector2(0.5, 0.5)), "a click on the pad maps to X/Y")
	live.picked.emit(Vector2(-1.0, 0.0))
	await wait()
	button("Choose node...").pressed.emit()
	await wait(1.0)
	var dialogs := find(get_tree().root, func(n: Node) -> bool: return n is ConfirmationDialog and n.visible, [])
	check(dialogs.size() == 1, "Choose node opens the selector")
	if dialogs.size() == 1:
		var trees := find(dialogs[0], func(n: Node) -> bool: return n is Tree and n.get_root() != null, [])
		var item: TreeItem = trees[0].get_root()
		while item != null and item.get_text(0) != "Right":
			item = item.get_next_in_tree()
		check(item != null and item.is_selectable(0), "a Sprite2D can be picked")
		item.select(0)
		await wait()
		dialogs[0].get_ok_button().pressed.emit()
		await wait(1.0)
		check(rig.nose_config.middle != null and rig.nose_config.middle.node_path == ^"Nose/Right", "picked node is stored")
		key(KEY_Z, true)
		await wait()
		check(rig.nose_config.middle == null, "and can be undone")

	print("save and reopen")
	for round: int in 3:
		EditorInterface.mark_scene_as_unsaved()
		EditorInterface.save_scene()
		await wait(1.0)
		check(_saved_position("Nose") == "Vector2(0, 22)", "file stores the rest position (%s)" % _saved_position("Nose"))
		check(rig.get_node("Nose").position.is_equal_approx(Vector2(-15, 22)), "pose is back after saving")
		EditorInterface.reload_scene_from_path(SCENE)
		await wait(1.5)
		rig = EditorInterface.get_edited_scene_root()
		check(rig.perspective_x == -1.0 and rig.perspective_y == 0.0, "X/Y restored")
		check(rig.get_node("Nose").position.is_equal_approx(Vector2(-15, 22)), "no drift after reopening")
		check(rig.nose_config.left.texture != null and rig.nose_config.right.node_path == ^"Nose/Right", "nose config restored")

	EditorInterface.get_selection().clear()
	EditorInterface.get_selection().add_node(rig)
	EditorInterface.edit_node(rig)
	await wait(1.0)
	get_tree().root.get_texture().get_image().save_png("res://editor_inspector.png")
	for scroll: ScrollContainer in [EditorInterface.get_inspector()]:
		scroll.scroll_vertical = 500
	await wait()
	get_tree().root.get_texture().get_image().save_png("res://editor_inspector_2.png")

	print("\nEDITOR TESTS: %d passed, %d failed" % [_passed, _failed])
	get_tree().quit(0 if _failed == 0 else 1)

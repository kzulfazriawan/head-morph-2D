extends SceneTree
## Second half of the editor test: a fresh process loads what the editor saved.

func _initialize() -> void:
	await process_frame
	var rig: HeadRig2D = load("res://editor_test_character.tscn").instantiate()
	root.add_child(rig)
	await process_frame
	await process_frame
	var ok: bool = (
		rig.perspective_x == -1.0
		and rig.nose_config.left.texture != null
		and rig.nose_config.right.node_path == ^"Nose/Right"
		and rig.get_node("Nose").position.is_equal_approx(Vector2(-15, 22))
		and rig.get_orientation() == HeadPerspectiveController.FaceOrientation.THREE_QUARTER_LEFT
	)
	print("REOPEN: ", "passed" if ok else "FAILED")
	quit(0 if ok else 1)

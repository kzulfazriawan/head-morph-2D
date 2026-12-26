extends SceneTree
## Headless tests. Run them with tests/run_tests.sh.

var _passed := 0
var _failed := 0
const Side = HeadPerspectiveController.FaceOrientation


func _initialize() -> void:
	# Nodes added before the first frame do not get _ready() straight away.
	await process_frame
	for method: Dictionary in get_method_list():
		if String(method.name).begins_with("test_"):
			print("- ", method.name)
			call(method.name)
			for child: Node in root.get_children():
				child.free()
	print("\n%d checks passed, %d failed" % [_passed, _failed])
	quit(0 if _failed == 0 else 1)


func check(ok: bool, what: String) -> void:
	if ok:
		_passed += 1
	else:
		_failed += 1
		print("  FAIL: ", what)


func near(a: Vector2, b: Vector2, what: String) -> void:
	check(a.distance_to(b) < 0.01, "%s: got %s, expected %s" % [what, a, b])


func make_rig() -> HeadRig2D:
	var rig := HeadRig2D.new()
	rig.name = "Rig"
	rig.controller_speed = 0.0
	root.add_child(rig)
	HeadRigScaffolder.construct(rig, rig)
	return rig


func pose(rig: HeadRig2D, x: float, y: float = 0.0) -> void:
	rig.perspective_x = x
	rig.perspective_y = y
	rig._process(0.016)


func part_of(rig: HeadRig2D, id: StringName) -> HeadPart:
	for part: HeadPart in rig.parts:
		if part.id == id:
			return part
	return null


func texture(size: int) -> Texture2D:
	return ImageTexture.create_from_image(Image.create_empty(size, size, false, Image.FORMAT_RGBA8))


func view(path: NodePath = NodePath(), tex: Texture2D = null) -> HeadNoseView:
	var result := HeadNoseView.new()
	result.node_path = path
	result.texture = tex
	return result


func add_nose_node(rig: HeadRig2D, title: String, node: Node2D = null) -> Node2D:
	if node == null:
		node = Sprite2D.new()
	node.name = title
	rig.get_node("Nose").add_child(node)
	node.owner = rig
	return node


func node_config(rig: HeadRig2D) -> HeadNoseConfig:
	add_nose_node(rig, "Left")
	add_nose_node(rig, "Right", Polygon2D.new())
	var config := HeadNoseConfig.new()
	config.left = view(^"Nose/Left")
	config.right = view(^"Nose/Right")
	rig.nose_config = config
	return config


func shown(rig: HeadRig2D) -> String:
	var names := PackedStringArray()
	for child: Node2D in rig.get_node("Nose").get_children():
		if child.visible:
			names.append(child.name)
	return ",".join(names)


# --- scaffolder -------------------------------------------------------------

func test_scaffold_every_part_resolves() -> void:
	var rig := make_rig()
	check(rig.parts.size() == 9, "nine parts")
	var ids := {}
	for row: Array in HeadRigScaffolder.SCAFFOLD:
		ids[row[0]] = true
	check(ids.size() == HeadRigScaffolder.SCAFFOLD.size(), "every scaffold id is unique")
	for part: HeadPart in rig.parts:
		check(rig.get_node_or_null(part.node_path) is Node2D, "%s resolves" % part.id)
	near(rig.get_node("Eyes/LeftEye").position, Vector2(-25, 0), "left eye position")


func test_scaffold_again_keeps_user_work() -> void:
	var rig := make_rig()
	rig.parts[0].offset_left.position = Vector2(-99, 3)
	var extra := HeadPart.new()
	extra.id = &"hat"
	rig.parts.append(extra)
	rig.get_node("Nose").position = Vector2(1, 2)
	var count := rig.find_children("*", "", true, false).size()
	HeadRigScaffolder.construct(rig, rig)
	near(rig.parts[0].offset_left.position, Vector2(-99, 3), "tuned pose kept")
	check(rig.parts.size() == 10, "custom part kept")
	near(rig.get_node("Nose").position, Vector2(1, 2), "node not moved")
	check(rig.find_children("*", "", true, false).size() == count, "no new nodes")


func test_ears_added_to_a_rig_without_them() -> void:
	var rig := make_rig()
	rig.parts = rig.parts.filter(func(p: HeadPart) -> bool: return not String(p.id).ends_with("_ear"))
	rig.get_node("Ear").free()
	part_of(rig, &"left_eyebrow").offset_left.position = Vector2(-77, 0)
	HeadRigScaffolder.construct(rig, rig)
	check(rig.parts.size() == 9, "ears added")
	check(rig.get_node_or_null("Ear/LeftEar/Visual") is Sprite2D, "left ear sprite")
	check(rig.get_node_or_null("Ear/RightEar/Visual") is Sprite2D, "right ear sprite")
	near(part_of(rig, &"left_eyebrow").offset_left.position, Vector2(-77, 0), "brow pose kept")


func test_ear_adjustments() -> void:
	var rig := make_rig()
	rig.adjustment_ear_spacing = 6.0
	rig.adjustment_ear_height = 3.0
	pose(rig, 0.0)
	near(rig.get_node("Ear/LeftEar").position, Vector2(-35, 8), "left ear")
	near(rig.get_node("Ear/RightEar").position, Vector2(35, 8), "right ear")
	near(rig.get_node("Eyebrows/LeftEyebrow").position, Vector2(-25, -18), "brow unaffected")


# --- perspective ------------------------------------------------------------

func _expect_all(x: float, y: float) -> void:
	var rig := make_rig()
	var rest := {}
	for part: HeadPart in rig.parts:
		rest[part.id] = rig.get_node(part.node_path).position
	pose(rig, x, y)
	for row: Array in HeadRigScaffolder.SCAFFOLD:
		var want: Vector2 = rest[row[0]] + Vector2(row[3] * x, -row[4] * y)
		near(rig.get_node(row[1]).position, want, "%s at %s,%s" % [row[0], x, y])
	pose(rig, 0.0, 0.0)
	for part: HeadPart in rig.parts:
		near(rig.get_node(part.node_path).position, rest[part.id], "%s returns" % part.id)


func test_perspective_x_alone() -> void:
	_expect_all(1.0, 0.0)
	_expect_all(-0.5, 0.0)


func test_perspective_y_alone() -> void:
	_expect_all(0.0, 1.0)
	_expect_all(0.0, -0.5)


func test_perspective_x_and_y() -> void:
	_expect_all(0.7, -0.4)
	_expect_all(-1.0, 1.0)


func test_rotation_scale_and_adjustments_combine() -> void:
	var rig := make_rig()
	var nose: Node2D = rig.get_node("Nose")
	nose.rotation = 0.2
	nose.scale = Vector2(2, 2)
	rig.rotation = 0.5
	var part: HeadPart = part_of(rig, &"nose")
	part.offset_right.rotation_degrees = 10.0
	part.offset_right.scale = Vector2(0.5, 1.0)
	rig.adjustment_nose_height = 8.0
	pose(rig, 1.0, 1.0)
	near(nose.position, Vector2(15, 22 - 8 + 8), "position")
	check(is_equal_approx(nose.rotation, 0.2 + deg_to_rad(10.0)), "rotation")
	near(nose.scale, Vector2(1, 2), "scale")
	check(is_equal_approx(rig.rotation, 0.5), "rig roll untouched")


func test_perspective_signal() -> void:
	var rig := make_rig()
	var count := [0]
	rig.perspective_changed.connect(func() -> void: count[0] += 1)
	rig.perspective_x = 0.5
	rig.perspective_x = 0.5
	rig.perspective_y = -0.5
	rig.perspective_x = NAN
	check(count[0] == 2, "two real changes, got %d" % count[0])
	check(rig.perspective_x == 0.5, "NaN ignored")


func test_smoothing_arrives() -> void:
	var rig := make_rig()
	rig.controller_speed = 10.0
	rig.perspective_x = 1.0
	rig._process(0.016)
	var first := rig.get_current_perspective().x
	check(first > 0.0 and first < 1.0, "eases")
	for i in 200:
		rig._process(0.016)
	check(rig.get_current_perspective() == Vector2(1, 0), "reaches target exactly")


func test_save_notifications() -> void:
	var rig := make_rig()
	pose(rig, 1.0)
	rig.notification(Node.NOTIFICATION_EDITOR_PRE_SAVE)
	near(rig.get_node("Nose").position, Vector2(0, 22), "rest while saving")
	rig.notification(Node.NOTIFICATION_EDITOR_POST_SAVE)
	near(rig.get_node("Nose").position, Vector2(15, 22), "pose back after saving")


func test_preview_off() -> void:
	var rig := make_rig()
	pose(rig, 1.0)
	rig.preview = false
	near(rig.get_node("Nose").position, Vector2(0, 22), "rest")
	rig.preview = true
	rig._process(0.016)
	near(rig.get_node("Nose").position, Vector2(15, 22), "not doubled")


# --- orientation ------------------------------------------------------------

func test_resolve_orientation() -> void:
	var f := Side.FRONT
	var l := Side.THREE_QUARTER_LEFT
	var r := Side.THREE_QUARTER_RIGHT
	# x, previous, enter, exit, expected
	for row: Array in [
		[0.0, f, 0.5, 0.4, f], [-0.49, f, 0.5, 0.4, f], [-0.5, f, 0.5, 0.4, l],
		[0.5, f, 0.5, 0.4, r], [-0.45, l, 0.5, 0.4, l], [-0.39, l, 0.5, 0.4, f],
		[0.45, r, 0.5, 0.4, r], [0.39, r, 0.5, 0.4, f], [0.6, l, 0.5, 0.4, r],
		[-0.6, r, 0.5, 0.4, l], [0.0, l, 0.5, 0.0, f], [0.0, r, 0.5, 0.0, f],
		[-0.5, l, 0.5, 0.5, l], [0.0, l, 0.5, 0.9, f], [0.0, f, 0.0, 0.0, f],
	]:
		var got := HeadPerspectiveController.resolve_orientation(row[0], row[1], row[2], row[3])
		check(got == row[4], "%s -> %d" % [row, got])


func test_threshold_reached_when_target_equals_it() -> void:
	for value: float in [0.35, 0.5, 0.7]:
		var rig := make_rig()
		rig.controller_speed = 10.0
		rig.orientation_enter_threshold = value
		rig.perspective_x = -value
		for i in 300:
			rig._process(0.016)
		check(rig.get_orientation() == Side.THREE_QUARTER_LEFT, "enter at %s" % value)
		rig.free()


func test_jitter_does_not_flicker() -> void:
	var rig := make_rig()
	node_config(rig)
	var changes := []
	rig.orientation_changed.connect(func(o: int) -> void: changes.append(o))
	for i in 40:
		pose(rig, 0.5 if i % 2 == 0 else 0.45)
	check(changes == [Side.THREE_QUARTER_RIGHT], "one change, got %s" % [changes])
	pose(rig, 0.0)
	check(changes == [Side.THREE_QUARTER_RIGHT, Side.FRONT], "back to front")


func test_saved_side_view_shows_at_once() -> void:
	var rig := HeadRig2D.new()
	rig.perspective_x = -1.0
	root.add_child(rig)
	check(rig.get_orientation() == Side.THREE_QUARTER_LEFT, "no ease-in on load")


# --- nose -------------------------------------------------------------------

func test_nose_nodes_switch() -> void:
	var rig := make_rig()
	node_config(rig)
	for step: Array in [[0.0, "Visual"], [-1.0, "Left"], [0.0, "Visual"], [1.0, "Right"], [-1.0, "Left"], [0.0, "Visual"]]:
		pose(rig, step[0])
		check(shown(rig) == step[1], "x=%s shows %s, got %s" % [step[0], step[1], shown(rig)])


func test_nose_explicit_middle_node() -> void:
	var rig := make_rig()
	var config := node_config(rig)
	add_nose_node(rig, "Middle")
	config.middle = view(^"Nose/Middle")
	pose(rig, 0.0)
	check(shown(rig) == "Middle", "middle node only, got " + shown(rig))


func test_nose_textures_switch_and_restore() -> void:
	var rig := make_rig()
	var sprite: Sprite2D = rig.get_node("Nose/Visual")
	var original := texture(4)
	var middle := texture(5)
	var left := texture(6)
	var right := texture(7)
	sprite.texture = original
	var config := HeadNoseConfig.new()
	config.left = view(NodePath(), left)
	config.right = view(NodePath(), right)
	rig.nose_config = config
	pose(rig, 0.0)
	check(sprite.texture == original, "unassigned middle keeps the built texture")
	pose(rig, -1.0)
	check(sprite.texture == left, "left texture")
	pose(rig, 1.0)
	check(sprite.texture == right, "right texture")
	pose(rig, 0.0)
	check(sprite.texture == original, "original back")
	config.middle = view(NodePath(), middle)
	pose(rig, 0.0)
	check(sprite.texture == middle, "middle texture")
	pose(rig, 1.0)
	rig.reset()
	check(sprite.texture == original, "reset restores")
	rig._process(0.016)
	rig.nose_config = null
	rig._process(0.016)
	check(sprite.texture == original, "removing config restores")


func test_nose_polygon_texture() -> void:
	var rig := make_rig()
	var polygon: Polygon2D = add_nose_node(rig, "Poly", Polygon2D.new())
	var config := HeadNoseConfig.new()
	config.left = view(^"Nose/Poly", texture(8))
	rig.nose_config = config
	pose(rig, -1.0)
	check(polygon.visible and polygon.texture == config.left.texture, "textured polygon shown")
	pose(rig, 0.0)
	check(not polygon.visible and polygon.texture == null, "hidden and restored")


func test_nose_missing_resources_fall_back() -> void:
	var rig := make_rig()
	var config := HeadNoseConfig.new()
	config.left = view(^"Nose/Nope")
	config.right = view()
	rig.nose_config = config
	for x: float in [-1.0, 1.0, 0.0]:
		pose(rig, x)
		check(shown(rig) == "Visual", "middle shown at %s" % x)
	var warnings := "\n".join(rig._get_configuration_warnings())
	check(warnings.contains("Left: its node was not found"), "broken path warned")
	check(warnings.contains("Right is not assigned"), "empty view warned")
	config.default_visual_path = ^"Gone"
	rig._process(0.016)
	check(shown(rig) == "Visual", "nothing valid: nose left alone")


func test_no_config_leaves_nose_alone() -> void:
	var rig := make_rig()
	var sprite: Sprite2D = rig.get_node("Nose/Visual")
	sprite.visible = false
	pose(rig, 1.0)
	check(not sprite.visible, "visibility not touched")


func test_reset_and_preview_restore_visibility() -> void:
	var rig := make_rig()
	node_config(rig)
	pose(rig, -1.0)
	rig.preview = false
	check(shown(rig) == "Visual,Left,Right", "as built, got " + shown(rig))


func test_nose_no_redundant_writes() -> void:
	var rig := make_rig()
	var sprite: Sprite2D = rig.get_node("Nose/Visual")
	var config := HeadNoseConfig.new()
	config.left = view(NodePath(), texture(9))
	rig.nose_config = config
	pose(rig, -1.0)
	var writes := [0]
	sprite.texture_changed.connect(func() -> void: writes[0] += 1)
	sprite.visibility_changed.connect(func() -> void: writes[0] += 1)
	for i in 100:
		rig._process(0.016)
	check(writes[0] == 0, "no writes while unchanged, got %d" % writes[0])


func test_nose_follows_rig() -> void:
	var rig := make_rig()
	node_config(rig)
	rig.adjustment_nose_height = 10.0
	pose(rig, 1.0, 1.0)
	near(rig.get_node("Nose/Right").global_position, Vector2(15, 22 - 8 + 10), "variant follows")
	var outside := Sprite2D.new()
	outside.name = "Stray"
	rig.add_child(outside)
	rig.nose_config.left = view(^"Stray")
	check("\n".join(rig._get_configuration_warnings()).contains("will not follow"), "warned")


# --- persistence and compatibility ------------------------------------------

func test_save_and_reload() -> void:
	var rig := make_rig()
	var config := node_config(rig)
	config.middle = view(NodePath(), texture(4))
	rig.perspective_x = -0.8
	rig.perspective_y = 0.6
	rig.orientation_enter_threshold = 0.7
	rig.orientation_exit_threshold = 0.3
	var packed := PackedScene.new()
	packed.pack(rig)
	check(ResourceSaver.save(packed, "user://rig.tscn") == OK, "saved")
	rig.free()
	var again: HeadRig2D = ResourceLoader.load("user://rig.tscn", "", ResourceLoader.CACHE_MODE_IGNORE).instantiate()
	root.add_child(again)
	check(is_equal_approx(again.perspective_x, -0.8), "x")
	check(is_equal_approx(again.perspective_y, 0.6), "y")
	check(is_equal_approx(again.orientation_enter_threshold, 0.7), "enter")
	check(is_equal_approx(again.orientation_exit_threshold, 0.3), "exit")
	check(again.nose_config != null and again.nose_config.middle.texture != null, "middle")
	check(again.nose_config.left.node_path == ^"Nose/Left", "left")
	check(again.nose_config.right.node_path == ^"Nose/Right", "right")
	again._process(0.016)
	check(shown(again) == "Left", "shows left after reload")


func test_version_1_0_scene_loads_and_repairs() -> void:
	var path: String = get_script().resource_path.get_base_dir() + "/fixtures/v1_0_character.tscn"
	var rig: HeadRig2D = load(path).instantiate()
	root.add_child(rig)
	check(rig.nose_config == null, "no nose config")
	check(is_equal_approx(rig.perspective_x, 0.3), "x restored")
	check(rig.adjustment_nose_height == 5.0, "adjustment restored")
	check(rig.parts.size() == 7, "parts restored")
	check(rig._get_configuration_warnings().size() == 4, "four broken paths reported")
	HeadRigScaffolder.construct(rig, rig)
	check(rig._get_configuration_warnings().is_empty(), "repaired: %s" % rig._get_configuration_warnings())
	check(rig.get_node_or_null("LeftEye") == null, "stray node moved")
	near(rig.get_node("Eyes/LeftEye").position, Vector2(-25, 0), "given its position")
	check(rig.get_node("Eyes/LeftEye").owner == rig, "owner set, so it saves")
	check(part_of(rig, &"nose").offset_right.position.x == 61.0, "tuned pose kept")

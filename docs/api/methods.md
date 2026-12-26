# Methods

[API index](index.md)

| Name | Class | Description |
|---|---|---|
| [add](classes/HeadPerspectiveWeight.md#add) | [HeadPerspectiveWeight](classes/HeadPerspectiveWeight.md) | Stacks another pose on this one. Position and rotation add; scale is multiplied by `lerp(1, res.scale, weight)`. |
| [_adjustment](classes/HeadRig2D.md#_adjustment) | [HeadRig2D](classes/HeadRig2D.md) | Private. Layout shift for a part id. |
| [apply](classes/HeadNoseSwitcher.md#apply) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Shows the view for an orientation, writing only values that differ. Falls back to middle, then to the default visual. If nothing is valid the nose is left as built. |
| [apply](classes/HeadRig2D.md#apply) | [HeadRig2D](classes/HeadRig2D.md) | Writes rest + pose + adjustment to each part, returns removed parts to rest, then shows the nose view. Does nothing when `preview` is false. |
| [_build_path](classes/HeadRigScaffolder.md#_build_path) | [HeadRigScaffolder](classes/HeadRigScaffolder.md) | Private. Creates the missing nodes along a path. |
| [_button](classes/HeadRigInspector.md#_button) | [HeadRigInspector](classes/HeadRigInspector.md) | Adds a button. |
| [_can_handle](classes/HeadRigInspector.md#_can_handle) | [HeadRigInspector](classes/HeadRigInspector.md) | True for HeadRig2D. |
| [_change](classes/HeadRigInspector.md#_change) | [HeadRigInspector](classes/HeadRigInspector.md) | Undoable property change. |
| [_change_nose](classes/HeadRigInspector.md#_change_nose) | [HeadRigInspector](classes/HeadRigInspector.md) | Writes view properties as one undo step, creating resources when needed. |
| [_change_perspective](classes/HeadRigInspector.md#_change_perspective) | [HeadRigInspector](classes/HeadRigInspector.md) | Sets both axes as one undo step. |
| [_compose](classes/HeadRig2D.md#_compose) | [HeadRig2D](classes/HeadRig2D.md) | Private. Total pose for a part. |
| [construct](classes/HeadRigScaffolder.md#construct) | [HeadRigScaffolder](classes/HeadRigScaffolder.md) | Creates missing nodes and parts. Existing parts, poses and nodes are kept. Moves the stray eye and eyebrow nodes that version 1.0 created. |
| [_draw](classes/XYPads.md#_draw) | [XYPads](classes/XYPads.md) | Draws axes, labels and ring. |
| [_dress](classes/HeadRigScaffolder.md#_dress) | [HeadRigScaffolder](classes/HeadRigScaffolder.md) | Private. Positions a part node and adds an empty Visual sprite. |
| [_enter_tree](classes/HeadRigPlugin.md#_enter_tree) | [HeadRigPlugin](classes/HeadRigPlugin.md) | Creates and registers the inspector. |
| [eval](classes/HeadPerspectiveController.md#eval) | [HeadPerspectiveController](classes/HeadPerspectiveController.md) | Mixes the left or right pose and the up or down pose of a part by the size of each axis. Changes no nodes. |
| [_exit_tree](classes/HeadRigPlugin.md#_exit_tree) | [HeadRigPlugin](classes/HeadRigPlugin.md) | Removes the inspector. |
| [_find](classes/HeadNoseSwitcher.md#_find) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Safe node lookup. |
| [_find_part](classes/HeadRigScaffolder.md#_find_part) | [HeadRigScaffolder](classes/HeadRigScaffolder.md) | Private. |
| [_follow](classes/HeadRigInspector.md#_follow) | [HeadRigInspector](classes/HeadRigInspector.md) | Keeps a control in step with a signal and undo history, and disconnects when it closes. |
| [_get_configuration_warnings](classes/HeadRig2D.md#_get_configuration_warnings) | [HeadRig2D](classes/HeadRig2D.md) | Reports broken part paths, inverted thresholds and nose setup problems in the Scene dock. |
| [get_current_perspective](classes/HeadRig2D.md#get_current_perspective) | [HeadRig2D](classes/HeadRig2D.md) | Returns the smoothed X/Y currently shown. |
| [get_orientation](classes/HeadRig2D.md#get_orientation) | [HeadRig2D](classes/HeadRig2D.md) | Returns the orientation currently shown. |
| [get_warnings](classes/HeadNoseSwitcher.md#get_warnings) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Lists setup problems. |
| [_gui_input](classes/XYPads.md#_gui_input) | [XYPads](classes/XYPads.md) | Turns mouse input into `picked`. |
| [_has_texture](classes/HeadNoseSwitcher.md#_has_texture) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. True for Sprite2D and Polygon2D. |
| [_init](classes/XYPads.md#_init) | [XYPads](classes/XYPads.md) | Sets minimum size and cursor. |
| [is_assigned](classes/HeadNoseView.md#is_assigned) | [HeadNoseView](classes/HeadNoseView.md) | True when the view has a node path or a texture. |
| [_move_under](classes/HeadRigScaffolder.md#_move_under) | [HeadRigScaffolder](classes/HeadRigScaffolder.md) | Private. Reparents, keeping transform and owners. |
| [_node](classes/HeadRig2D.md#_node) | [HeadRig2D](classes/HeadRig2D.md) | Private. Resolves a part path; null if the part, path or node is missing. |
| [_nose_slot](classes/HeadRigInspector.md#_nose_slot) | [HeadRigInspector](classes/HeadRigInspector.md) | Adds the pickers for one view. |
| [_nose_view](classes/HeadRigInspector.md#_nose_view) | [HeadRigInspector](classes/HeadRigInspector.md) | The stored view or null. |
| [_notification](classes/HeadRig2D.md#_notification) | [HeadRig2D](classes/HeadRig2D.md) | Calls `reset()` before the editor saves and `apply()` afterwards, so scenes store rest transforms. |
| [_parse_begin](classes/HeadRigInspector.md#_parse_begin) | [HeadRigInspector](classes/HeadRigInspector.md) | Builds the panel. |
| [_perspective_pad](classes/HeadRigInspector.md#_perspective_pad) | [HeadRigInspector](classes/HeadRigInspector.md) | Adds the XY pad, snap box and centre button. |
| [_pick_nose_node](classes/HeadRigInspector.md#_pick_nose_node) | [HeadRigInspector](classes/HeadRigInspector.md) | Converts a scene-root path to a rig path and stores it. |
| [_process](classes/HeadRig2D.md#_process) | [HeadRig2D](classes/HeadRig2D.md) | Advances smoothing, updates orientation and applies the pose. |
| [_ready](classes/HeadRig2D.md#_ready) | [HeadRig2D](classes/HeadRig2D.md) | Starts the shown X/Y at the saved target, so a saved side view appears without easing in. |
| [_release](classes/HeadNoseSwitcher.md#_release) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Restores a node and forgets it. Handles freed nodes. |
| [reset](classes/HeadRig2D.md#reset) | [HeadRig2D](classes/HeadRig2D.md) | Puts posed nodes back at rest and restores nose visibility and textures. |
| [_reset_layout](classes/HeadRigInspector.md#_reset_layout) | [HeadRigInspector](classes/HeadRigInspector.md) | Returns all eight adjustments to 0 in one undo step. |
| [resolve_orientation](classes/HeadPerspectiveController.md#resolve_orientation) | [HeadPerspectiveController](classes/HeadPerspectiveController.md) | Picks the orientation. A side is entered at /x/ >= enter and kept while /x/ >= exit. |
| [restore](classes/HeadNoseSwitcher.md#restore) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Puts visibility and textures back. |
| [_restore_texture](classes/HeadNoseSwitcher.md#_restore_texture) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Returns a replaced texture. |
| [_slider](classes/HeadRigInspector.md#_slider) | [HeadRigInspector](classes/HeadRigInspector.md) | Adds a slider bound to a rig property. |
| [start](classes/HeadPerspectiveWeight.md#start) | [HeadPerspectiveWeight](classes/HeadPerspectiveWeight.md) | Creates a pose in one line. |
| [step](classes/HeadPerspectiveController.md#step) | [HeadPerspectiveController](classes/HeadPerspectiveController.md) | Moves `current` towards `target`, independent of frame rate. |
| [_sync_slider](classes/HeadRigInspector.md#_sync_slider) | [HeadRigInspector](classes/HeadRigInspector.md) | Updates a slider without emitting. |
| [_target](classes/HeadNoseSwitcher.md#_target) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Node a view draws on; null for a broken path, warning once. |
| [_unwatch](classes/HeadNoseConfig.md#_unwatch) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Private. Undoes `_watch`. |
| [_update_orientation](classes/HeadRig2D.md#_update_orientation) | [HeadRig2D](classes/HeadRig2D.md) | Private. Resolves the orientation and emits `orientation_changed` when it differs. |
| [view_for](classes/HeadNoseConfig.md#view_for) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Returns the view stored for an orientation. |
| [_watch](classes/HeadNoseConfig.md#_watch) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Private. Forwards a view's `changed` to the config. |

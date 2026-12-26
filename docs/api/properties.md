# Properties and constants

[API index](index.md)

| Name | Class | Description |
|---|---|---|
| [adjustment_brow_height](classes/HeadRig2D.md#adjustment_brow_height) | [HeadRig2D](classes/HeadRig2D.md) | Moves the eyebrows vertically; positive is down. |
| [adjustment_brow_spacing](classes/HeadRig2D.md#adjustment_brow_spacing) | [HeadRig2D](classes/HeadRig2D.md) | Moves both eyebrows outward. |
| [adjustment_ear_height](classes/HeadRig2D.md#adjustment_ear_height) | [HeadRig2D](classes/HeadRig2D.md) | Moves the ears vertically; positive is down. |
| [adjustment_ear_spacing](classes/HeadRig2D.md#adjustment_ear_spacing) | [HeadRig2D](classes/HeadRig2D.md) | Moves both ears outward (negative: together). |
| [adjustment_eye_height](classes/HeadRig2D.md#adjustment_eye_height) | [HeadRig2D](classes/HeadRig2D.md) | Moves the eyes vertically; positive is down. |
| [adjustment_eye_spacing](classes/HeadRig2D.md#adjustment_eye_spacing) | [HeadRig2D](classes/HeadRig2D.md) | Moves both eyes outward (negative: together). |
| [adjustment_mouth_height](classes/HeadRig2D.md#adjustment_mouth_height) | [HeadRig2D](classes/HeadRig2D.md) | Moves the mouth vertically; positive is down. |
| [adjustment_nose_height](classes/HeadRig2D.md#adjustment_nose_height) | [HeadRig2D](classes/HeadRig2D.md) | Moves the nose part vertically; positive is down. |
| [controller_speed](classes/HeadRig2D.md#controller_speed) | [HeadRig2D](classes/HeadRig2D.md) | How fast the shown X/Y follows the target. 0 or less is instant. |
| [current](classes/HeadPerspectiveController.md#current) | [HeadPerspectiveController](classes/HeadPerspectiveController.md) | The smoothed X/Y. |
| [default_visual_path](classes/HeadNoseConfig.md#default_visual_path) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Visual used by views that name no node. |
| [id](classes/HeadPart.md#id) | [HeadPart](classes/HeadPart.md) | Name of the part. Selects the layout adjustment. |
| [Inspector](classes/HeadRigPlugin.md#inspector) | [HeadRigPlugin](classes/HeadRigPlugin.md) | The inspector script. |
| [_inspector](classes/HeadRigPlugin.md#_inspector) | [HeadRigPlugin](classes/HeadRigPlugin.md) | Private. Kept so it can be removed. |
| [LAYOUT_SLIDERS](classes/HeadRigInspector.md#layout_sliders) | [HeadRigInspector](classes/HeadRigInspector.md) | Rows of [property, label, min, max, step]. |
| [left](classes/HeadNoseConfig.md#left) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Three-quarter-left view. |
| [middle](classes/HeadNoseConfig.md#middle) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Front view, and the fallback for an unusable side view. |
| [node_path](classes/HeadNoseView.md#node_path) | [HeadNoseView](classes/HeadNoseView.md) | Node2D shown for this view, relative to the rig. Empty uses the default visual. |
| [node_path](classes/HeadPart.md#node_path) | [HeadPart](classes/HeadPart.md) | Path from the rig to a Node2D. |
| [_nose](classes/HeadRig2D.md#_nose) | [HeadRig2D](classes/HeadRig2D.md) | Private. Shows the active nose view. |
| [nose_config](classes/HeadRig2D.md#nose_config) | [HeadRig2D](classes/HeadRig2D.md) | The three nose views. When null the rig does not touch nose visibility or textures. |
| [NOSE_SLOTS](classes/HeadRigInspector.md#nose_slots) | [HeadRigInspector](classes/HeadRigInspector.md) | Rows of [config property, label]. |
| [offset_down](classes/HeadPart.md#offset_down) | [HeadPart](classes/HeadPart.md) | Pose change at Y = -1. Null means no change. |
| [offset_left](classes/HeadPart.md#offset_left) | [HeadPart](classes/HeadPart.md) | Pose change at X = -1. Null means no change. |
| [offset_right](classes/HeadPart.md#offset_right) | [HeadPart](classes/HeadPart.md) | Pose change at X = 1. Null means no change. |
| [offset_up](classes/HeadPart.md#offset_up) | [HeadPart](classes/HeadPart.md) | Pose change at Y = 1. Null means no change. |
| [_orientation](classes/HeadRig2D.md#_orientation) | [HeadRig2D](classes/HeadRig2D.md) | Private. The orientation currently shown. |
| [orientation_enter_threshold](classes/HeadRig2D.md#orientation_enter_threshold) | [HeadRig2D](classes/HeadRig2D.md) | The face becomes three-quarter when the shown /X/ reaches this. |
| [orientation_exit_threshold](classes/HeadRig2D.md#orientation_exit_threshold) | [HeadRig2D](classes/HeadRig2D.md) | The face returns to front when the shown /X/ drops below this. |
| [parts](classes/HeadRig2D.md#parts) | [HeadRig2D](classes/HeadRig2D.md) | The list of parts the rig poses. |
| [_perspective](classes/HeadRig2D.md#_perspective) | [HeadRig2D](classes/HeadRig2D.md) | Private. Smoothing and pose maths. |
| [perspective_x](classes/HeadRig2D.md#perspective_x) | [HeadRig2D](classes/HeadRig2D.md) | Target horizontal view: -1 screen left, 0 front, 1 screen right. |
| [perspective_y](classes/HeadRig2D.md#perspective_y) | [HeadRig2D](classes/HeadRig2D.md) | Target vertical view: -1 down, 0 front, 1 up. |
| [position](classes/HeadPerspectiveWeight.md#position) | [HeadPerspectiveWeight](classes/HeadPerspectiveWeight.md) | Offset in pixels. Negative Y is up. |
| [preview](classes/HeadRig2D.md#preview) | [HeadRig2D](classes/HeadRig2D.md) | When true the rig poses its parts. Turning it off puts every node back and restores nose visibility and textures. |
| [_rest](classes/HeadRig2D.md#_rest) | [HeadRig2D](classes/HeadRig2D.md) | Private. Node to its authored position, rotation and scale. |
| [right](classes/HeadNoseConfig.md#right) | [HeadNoseConfig](classes/HeadNoseConfig.md) | Three-quarter-right view. |
| [rotation_degrees](classes/HeadPerspectiveWeight.md#rotation_degrees) | [HeadPerspectiveWeight](classes/HeadPerspectiveWeight.md) | Extra rotation in degrees, positive clockwise. |
| [SCAFFOLD](classes/HeadRigScaffolder.md#scaffold) | [HeadRigScaffolder](classes/HeadRigScaffolder.md) | Rows of [id, path, position, shift at X edge, shift at Y edge]. |
| [scale](classes/HeadPerspectiveWeight.md#scale) | [HeadPerspectiveWeight](classes/HeadPerspectiveWeight.md) | Size multiplier. |
| [SETTLE_DISTANCE](classes/HeadPerspectiveController.md#settle_distance) | [HeadPerspectiveController](classes/HeadPerspectiveController.md) | Closer than this to the target counts as arrived. |
| [snap](classes/XYPads.md#snap) | [XYPads](classes/XYPads.md) | Lock picks to the grid. |
| [snap_step](classes/XYPads.md#snap_step) | [XYPads](classes/XYPads.md) | Grid spacing. |
| [texture](classes/HeadNoseView.md#texture) | [HeadNoseView](classes/HeadNoseView.md) | Texture placed on the Sprite2D or Polygon2D while the view is active. |
| [_textures](classes/HeadNoseSwitcher.md#_textures) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Node to the texture a view replaced. |
| [THRESHOLD_MARGIN](classes/HeadPerspectiveController.md#threshold_margin) | [HeadPerspectiveController](classes/HeadPerspectiveController.md) | Tolerance when comparing 32-bit vector values with thresholds. |
| [undo](classes/HeadRigInspector.md#undo) | [HeadRigInspector](classes/HeadRigInspector.md) | Set by plugin.gd. Every panel edit goes through it. |
| [value](classes/XYPads.md#value) | [XYPads](classes/XYPads.md) | Where the ring is drawn. Call queue_redraw() after setting it. |
| [_visibility](classes/HeadNoseSwitcher.md#_visibility) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Node to its original visibility. |
| [_warned](classes/HeadNoseSwitcher.md#_warned) | [HeadNoseSwitcher](classes/HeadNoseSwitcher.md) | Private. Broken paths already reported. |

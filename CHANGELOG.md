# Changelog

## 0.1.2 - 2026-12-26

### Fixed
- **Create hierarchy** did not create the ears. The ear rows used the IDs `left_eyebrow` and
  `right_eyebrow`, so they were treated as parts that already existed. They are now `left_ear`
  and `right_ear`.
- `adjustment_ear_spacing` and `adjustment_ear_height` had no effect on any node.
- Inspector tooltips for the ear and eye spacing properties described the wrong part.

### Added
- **Ears X (spacing)** and **Ears Y** sliders, included in **Reset face layout**.
- Tests and documentation for the ears.

### Upgrading
- Press **Create hierarchy** once on each existing rig to add `Ear/LeftEar` and `Ear/RightEar`.

## 1.1.0 - 2026-12-26

### Fixed
- Eyes and eyebrows did not respond to Perspective X/Y: **Create hierarchy** built them at the wrong paths.
- Saving stored the posed face, so the pose was added again on every reopen.
- Selecting a rig raised "Signal is already connected" errors, and only the first slider stayed in sync.
- **Create hierarchy** replaced all parts, discarding tuned poses.

### Added
- Nose Middle, Left and Right views (texture, Sprite2D or Polygon2D) with automatic switching.
- Configurable enter and exit thresholds; `orientation_changed` and `perspective_changed` signals.
- Perspective X/Y pad in the panel, with snap and centre.
- **Reset face layout** button (the function existed but had no button).
- Configuration warnings for broken paths and nose setup.
- Documentation and tests.

### Changed
- A saved side view now appears immediately on load instead of easing in from the front.
- Smoothing now lands exactly on the target.
- Version set to 1.1.0.

### Compatibility
- 1.0 scenes load. See [upgrading](docs/installation.md#upgrading-from-10) for two manual steps.

### Known issues
- **Create hierarchy** cannot be undone.
- Positions already baked into 1.0 scenes cannot be recovered automatically.
- No polygon vertex deformation and no profile view.

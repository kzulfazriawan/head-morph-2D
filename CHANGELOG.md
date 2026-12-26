# Changelog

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

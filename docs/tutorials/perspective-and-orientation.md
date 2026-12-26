# Perspective and orientation

[Tutorials](index.md)

## Perspective X and Y
Set them with the pad, the **Controller > Perspective** fields, or a script. **Snap to 0.25** and
**Centre perspective** help when testing. Dragging is undoable and the values are saved.

## Orientations
| Shown X | Orientation | Nose |
|---|---|---|
| near 0 | FRONT | Middle |
| -enter or lower | THREE_QUARTER_LEFT | Left |
| enter or higher | THREE_QUARTER_RIGHT | Right |

## Hysteresis
Under **Orientation**: enter (default 0.5) and exit (default 0.4). Once turned, the face stays
turned until |X| drops **below** exit, so a value hovering near a threshold does not flicker.

A saved scene with |X| between exit and enter opens as FRONT, because there is no history to
keep it turned.

## Test the transitions
1. Set exit 0.4 and enter 0.5.
2. Set X to 0.45 from 0: the middle nose stays.
3. Set 0.5: right nose. Set 0.45: still right. Set 0.39: middle.
4. Repeat with negative values.

Perspective Y never changes the nose view; it only moves the face.

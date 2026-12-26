# Configuring head rigging

[Tutorials](index.md)

Each element of **Parts** holds four poses:

| Pose | Used when | Weight |
|---|---|---|
| offset_left | X below 0 | size of X |
| offset_right | X above 0 | size of X |
| offset_up | Y above 0 | size of Y |
| offset_down | Y below 0 | size of Y |

1. Open a part, then open (or create) a pose resource.
2. Set `position` in pixels (negative Y is up), `rotation_degrees`, and `scale`.
3. Drag the pad to check it.

Example: to narrow the far eye when facing right, set the left eye's `offset_right.scale` to
`(0.85, 1)`.

**Controller > Speed** sets how quickly the face follows. 0 is instant.

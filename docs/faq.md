# FAQ

[Home](index.md)

**Which way is left?** The left of the screen (negative X).

**Does rotating the character switch the nose?** No. Only Perspective X does.

**Does it work in the running game?** Yes, while Preview is on.

**Can the nose views be Polygon2D?** Yes. They move with the `Nose` node; vertices are not deformed.

**Can two rigs share a nose config?** Yes, if their node paths match. State is kept per rig.

**Can I animate Perspective X?** It is an ordinary float property, so an AnimationPlayer or Tween
can drive it. This is not covered by the tests.

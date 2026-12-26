# Project structure

[Home](../index.md)

```text
plugin.cfg, plugin.gd      entry point
src/components/            HeadPart, HeadNoseView, HeadNoseConfig, HeadRigScaffolder
src/editors/               inspector panel and XY pad
src/nodes/                 HeadRig2D, controller, nose switcher
src/resources/             HeadPerspectiveWeight (head_perspective_math.gd)
tests/                     headless tests, editor test, fixture, docs checker
docs/                      this documentation
```
Keep the `.uid` files next to their scripts; scenes refer to them.

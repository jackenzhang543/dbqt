# DragonBones Qt Native (using ./dragonBones)

This project uses the official `DragonBones/src/dragonBones` sources placed directly under `./dragonBones`.

## Important

The ZIP you uploaded did not include RapidJSON. To keep the official parser working, this project adds a very small compatibility header at `./rapidjson/document.h` implemented on top of Qt JSON.

## Layout

- `./dragonBones` — official DragonBones core sources from your zip
- `./rapidjson/document.h` — compatibility shim so the official parser can compile
- `./src` — Qt backend, bridge, and QML item

## Build

```bash
cmake -S . -B build
cmake --build build
```

## Asset paths in QML

Default `Main.qml` points to:

- `qrc:/dragonbones/samples/XingXiang_ske.json`
- `qrc:/dragonbones/samples/XingXiang_tex.json`
- `qrc:/dragonbones/samples/XingXiang_tex.png`

If your assets live elsewhere, change those three lines in `qml/Main.qml`.

## Current scope

This version is built to be directly runnable with the official core under `./dragonBones` and a native Qt Quick scene graph item.

Implemented:
- official DragonBones core loading
- official factory / armature / animation update loop
- native Qt Quick rendering via `QQuickItem::updatePaintNode()`
- image slot rendering
- basic mesh rendering
- child armature recursion

Not fully equivalent to mature engine backends yet:
- special blend modes are not fully mapped to Qt Quick materials
- clipping / mask is not implemented in the scene graph path yet
- path / bounding-box display types are not rendered yet
- mesh support is intentionally conservative

If your first local build throws errors, send me the first error only.

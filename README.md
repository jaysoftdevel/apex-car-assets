# Apex Relay vehicle inputs

## Add a car

1. Install the two build dependencies in the Python environment used by CMake. On Linux run `python3 -m pip install numpy scipy`. On Windows run `py -3 -m pip install numpy scipy`. A virtual environment is fine. For a custom interpreter, set `JSD_GUARD_PYTHON` when configuring CMake.
2. Put one vehicle per GLB in `car-assets/input/`. Subfolders and mixed-case GLB extensions work. The supplied Notchback is already there.
3. Run the normal game build from the checkout root with `./build.sh game-engine` or `build.bat game-engine`. Use the usual configuration arguments. Open the car selector and choose **Notchback**. The benchmark accepts `--car glb-car-08` or `--car Notchback`.

No Blender installation is needed. The build leaves local Blender projects, their backups, and the 15 stock player cars and eight traffic models alone. Source GLBs are separate from the stock runtime files under `car-assets/assets/vehicles/`. Keep calibrated stock replacements in the existing workflow with `python3 tools/update_car.py --list` and `python3 tools/update_car.py SLOT --source PATH/SLOT.glb --check`.

## How the build works

CMake calls `tools/prebuild_cars.py` during configuration, before any vehicle code compiles. This also applies to standalone vehicle and car asset targets. Override the input directory with `-DAPEX_CAR_INPUT=/path/to/cars` if needed. The game and vehicle pack must use the same inputs and slot registry. The normal build handles both. Reconfigure all build directories when sharing a checkout between presets.

The pre-build validates the batch and writes a header, manifest and vehicle GLBs under `<build>/glb-cars/`. The manifest includes source and output fingerprints, dimensions, the triangle count at each detail level, light settings and image counts. Only changed inputs or damaged outputs need a new conversion. The loose build and release pack read the same manifest. A failed conversion stops configuration before publishing any car from that batch.

Vehicle identities come from the node's `extras.vehicle.id` or the file stem. IDs are normalized to lowercase ASCII slugs and prefixed with `glb-`. Names come from the vehicle node or file stem. Keep IDs unique and stable when changing artwork. The append-only `car-assets/glb-slots.json` keeps existing player IDs stable across renames and reordering. Keep it with the source files, including across clean builds. Removing an input retires its slot from selection. Restore the same ID to reuse the slot. Back up saves before retiring a vehicle you own. Run one configure at a time when adding models to this shared registry.

To check the batch without compiling, run `python3 -B tools/prebuild_cars.py`. The default output is `build/glb-cars/`. CMake uses its own build directory. Use `python3 -B tests/test_glb_prebuild.py` for fixture tests. With tests enabled, the CTest cases are `relay-glb-prebuild` and `relay-glb-cars`. The latter loads each model through JSD and exercises fitted lights, wheels, registration and shadow casters.

## Source requirements

Use a static, self-contained glTF 2.0 binary with a default scene, uncompressed triangle meshes and four wheels in their rest pose. Keep each wheel physically disconnected from the body. Several nodes, indexed or unindexed triangles, interleaved buffers, parent transforms, vertex colors, normals and one UV set are supported. Embed PNG or JPEG maps. The renderer consumes base color, metallic and roughness, normal and emissive maps. Export without skinning, animation, morphs, Draco, meshopt, sparse accessors or texture transforms. Each cooked car must fit the engine's 128 MiB asset limit. Consolidate materials if the compiler reports too many batches. The catalog supports up to 190 reserved import slots.

Defaults are meters, +Y up, +Z forward. The importer reads `extras.vehicle` from the root vehicle node. An optional adjacent JSON file can override units, orientation, name and ID. For example, `coupe.glb` can have a `coupe.json` file containing

```json
{
  "id": "coupe-07",
  "name": "Coupe 07",
  "upAxis": "+Y",
  "forwardAxis": "-Z",
  "metersPerUnit": 1.0
}
```

If wheels are fused to the body, use separate islands when possible. Alternatively add a `wheels` array to the JSON. List four rows in front negative X, front positive X, rear negative X, rear positive X order. Each row is `[hubX, hubY, hubZ, radius, treadWidth]` in meters after axis conversion, centered on the horizontal bounding box with Y zero at ground level. This override partitions triangles by wheel cylinders. Inspect the result closely if the body intersects those cylinders.

The near level keeps all source triangles. Medium and far models cluster vertices with UV-aware grouping. The compiler extracts hub-local wheels for steering and suspension. It retains the punctual lights and their metadata and maps recognized head, tail, reverse and signal nodes to the game's circuits. For reliable mapping, use `extras.vehicleLight.role` with `headlight`, `taillight`, `reverse` or `indicator`, plus `end` with `front` or `rear`. Optional `onIntensityCd` sets the reference output. The runtime fits emitting patches to the body, normalizes brightness to the game's exposure and uses its own beam profiles. It estimates missing light positions, including reverse lamps on the Notchback.

Geometry provides dimensions, axles, tread and ride height. Use a matching `.stats.json` file for engine, drivetrain and suspension settings. For example, `assets/vehicles/player/11-Pico.stats.json` applies to `11-Pico.glb` in the same folder or its archived copy. See the parent game’s `VEHICLES.md` for the format. Rebuild to update the simulation, tuning and synthesized engine audio. A visual GLB cannot establish real engine performance. Single-atlas vehicles keep their baked colors and share a body mesh. They do not gain individually authored doors, interior instruments or separate paint masks through conversion.

# car-assets 0.0.1

The assets directory holds the playable cars, their three mesh detail levels and engine audio. Runtime GLBs use a left-hand-drive layout and include fitted light locators for headlamps, taillamps, reversing lights and indicators at all three detail levels. The Gritline 16 is the used career starter. Its 1.323 m roof, raked glazing, rearward-leaning seats, working gauges and transverse engine bay are authored in `apex-car-models/tools/build_gritline.py` and its companion modules. The script can export both the runtime GLB and an editable Blender scene with packed textures and studio lighting. The authoring directory contains the Daybreak 20 Blender project and five additional original concepts. The vehicle pack uses the contents of assets.

Extract into Apex Game Base 0.0.1. Run build.sh or build.bat to create the vehicle pack, or the corresponding clean script to remove its standalone output. For geometry and audio authoring tools, see apex-car-models/tools.

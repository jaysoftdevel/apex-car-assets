# car-assets 0.0.1

The assets directory holds the playable cars, their three mesh detail levels and engine audio. Each runtime GLB includes fitted light locators for its headlamps, taillamps, reversing lights and indicators at all three detail levels. The Gritline 16 is the used career starter. Its swept bumpers, rolled wheel openings, fitted lamps, and worn cabin are authored in `apex-car-models/tools/build_gritline.py`. The script can export both the runtime GLB and an editable Blender scene. The authoring directory contains the Daybreak 20 Blender project and five additional original concepts. The vehicle pack uses the contents of assets.

Extract into Apex Game Base 0.0.1. Run build.sh or build.bat to create the vehicle pack, or the corresponding clean script to remove its standalone output. For geometry and audio authoring tools, see apex-car-models/tools.

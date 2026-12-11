relay_pack(vehicle "${CMAKE_CURRENT_SOURCE_DIR}/assets")
add_custom_target(relay-car-assets-build DEPENDS relay-vehicle-pack)

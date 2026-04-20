add_subdirectory(features)

pybind11_add_module(pydsopp pydsopp.cpp)
set_target_properties(pydsopp PROPERTIES OUTPUT_NAME "_pydsopp")
target_link_libraries(pydsopp PRIVATE features_wrapper)

set(PY_SOPHUS "${sophus_INCLUDE_DIR}/py")
get_target_property(STORAGE_PATH storage BINARY_DIR)

set(LIST_OF_CONFIGURED_FILES
    transformations/__sophus_import.py
    storage/track_storage.py)
set(LIST_OF_COPYED_FILES
    __init__.py
    utils/extract_images.py
    utils/point_cloud_exporter.py
    utils/track2json.py
    utils/track2colmap.py
    utils/nerf_exporter.py
    utils/__init__.py
    storage/__init__.py
    storage/proto/__init__.py
    track/track.py
    transformations/utils.py
    transformations/__init__.py
    transformations/motion.py
    track/camera_calibration.py
    track/frame.py
    track/__init__.py
    track/export/colmap_track_export.py
    track/export/json_track_export.py)

add_custom_target(pydsopp_lib ALL DEPENDS proto_python sophus
                                          ${LIST_OF_CONFIGURED_FILES})

file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}")
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/transformations")
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/storage")
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/storage/proto")
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/utils")
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/track")
file(MAKE_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}/track/export")

foreach(file ${LIST_OF_CONFIGURED_FILES})
  configure_file("${CMAKE_CURRENT_SOURCE_DIR}/${file}"
                 "${CMAKE_CURRENT_BINARY_DIR}/${file}")
endforeach()

foreach(file ${LIST_OF_COPYED_FILES})
  add_custom_command(
    TARGET pydsopp_lib
    POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy "${CMAKE_CURRENT_SOURCE_DIR}/${file}"
            "${CMAKE_CURRENT_BINARY_DIR}/${file}")
endforeach()

install(TARGETS pydsopp LIBRARY DESTINATION pydsopp)

foreach(file ${LIST_OF_CONFIGURED_FILES})
  get_filename_component(destination "${file}" DIRECTORY)
  install(FILES "${CMAKE_CURRENT_BINARY_DIR}/${file}" DESTINATION "pydsopp/${destination}")
endforeach()

foreach(file ${LIST_OF_COPYED_FILES})
  get_filename_component(destination "${file}" DIRECTORY)
  install(FILES "${CMAKE_CURRENT_SOURCE_DIR}/${file}" DESTINATION "pydsopp/${destination}")
endforeach()

install(FILES ${PROTO_PY} DESTINATION pydsopp/storage/proto)

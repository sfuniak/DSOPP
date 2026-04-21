add_subdirectory(features)
add_subdirectory(python_reader)

set(EXPORT_TEST_DATA "${CMAKE_CURRENT_SOURCE_DIR}/../test_data/pydsopp/export")

add_test(
  NAME test_pydsopp_json_exporter
  COMMAND
    bash "${CMAKE_CURRENT_SOURCE_DIR}/test_json_exporter.sh"
    "${EXPORT_TEST_DATA}/small_track.bin"
    "${EXPORT_TEST_DATA}/small_track.json")

set_tests_properties(test_pydsopp_json_exporter
                     PROPERTIES WORKING_DIRECTORY "${CMAKE_CURRENT_BINARY_DIR}")

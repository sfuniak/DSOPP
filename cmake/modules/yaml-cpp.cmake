find_package(yaml-cpp REQUIRED CONFIG)
dsopp_resolve_target(yaml_cpp_package_target yaml-cpp::yaml-cpp yaml-cpp)

if(NOT yaml_cpp_package_target)
  message(FATAL_ERROR "Unable to locate an upstream yaml-cpp CMake target")
endif()

dsopp_define_interface_target(yaml-cpp ${yaml_cpp_package_target})

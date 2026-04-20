find_package(cnpy REQUIRED CONFIG)
dsopp_resolve_target(cnpy_package_target cnpy::cnpy cnpy)

if(NOT cnpy_package_target)
  message(FATAL_ERROR "Unable to locate an upstream cnpy CMake target")
endif()

dsopp_define_interface_target(cnpy ${cnpy_package_target})

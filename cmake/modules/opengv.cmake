find_package(opengv REQUIRED CONFIG)
dsopp_resolve_target(opengv_package_target opengv::opengv opengv)

if(NOT opengv_package_target)
  message(FATAL_ERROR "Unable to locate an upstream opengv CMake target")
endif()

dsopp_define_interface_target(opengv ${opengv_package_target})

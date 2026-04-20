find_package(glog REQUIRED CONFIG)
dsopp_resolve_target(glog_package_target glog::glog glog)

if(NOT glog_package_target)
  message(FATAL_ERROR "Unable to locate an upstream glog CMake target")
endif()

dsopp_define_interface_target(glog ${glog_package_target})

find_package(gflags REQUIRED CONFIG)
dsopp_resolve_target(gflags_package_target
                     gflags::gflags
                     gflags::gflags_shared
                     gflags::gflags_static
                     gflags_shared
                     gflags_static)

if(NOT gflags_package_target)
  message(FATAL_ERROR "Unable to locate an upstream gflags CMake target")
endif()

dsopp_define_interface_target(gflags ${gflags_package_target})

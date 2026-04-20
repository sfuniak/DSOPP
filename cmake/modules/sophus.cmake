find_package(Sophus QUIET CONFIG)
dsopp_resolve_target(sophus_package_target Sophus::Sophus Sophus::sophus Sophus)

if(sophus_package_target)
  get_target_property(sophus_INCLUDE_DIR ${sophus_package_target} INTERFACE_INCLUDE_DIRECTORIES)
  dsopp_define_interface_target(sophus ${sophus_package_target})
  return()
endif()

find_path(sophus_INCLUDE_DIR sophus/se3.hpp REQUIRED)
dsopp_define_interface_target(sophus eigen)
set_target_properties(sophus PROPERTIES
                      INTERFACE_INCLUDE_DIRECTORIES "${sophus_INCLUDE_DIR}")

 find_package(Pangolin REQUIRED CONFIG)

dsopp_define_interface_target(pangolin)
set_target_properties(pangolin PROPERTIES
                      INTERFACE_INCLUDE_DIRECTORIES "${Pangolin_INCLUDE_DIRS}"
                      INTERFACE_LINK_LIBRARIES "${Pangolin_LIBRARIES}")

find_package(Pangolin REQUIRED CONFIG)

dsopp_define_interface_target(pangolin)
set_target_properties(pangolin PROPERTIES
                      INTERFACE_SYSTEM_INCLUDE_DIRECTORIES "${Pangolin_INCLUDE_DIRS}"
                      INTERFACE_LINK_LIBRARIES "${Pangolin_LIBRARIES}")
target_compile_options(
  pangolin INTERFACE -Wno-gnu-zero-variadic-macro-arguments
                     -Wno-sign-conversion -Wno-implicit-int-float-conversion
                     -Wno-gnu-anonymous-struct -Wno-nested-anon-types
                     -Wno-float-conversion -Wno-implicit-int-conversion
                     -Wno-mismatched-tags)

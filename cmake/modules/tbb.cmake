find_package(TBB REQUIRED CONFIG)

if(NOT TARGET TBB::tbb)
  message(FATAL_ERROR "Unable to locate TBB::tbb from the installed TBB package")
endif()

dsopp_define_interface_target(tbb TBB::tbb)

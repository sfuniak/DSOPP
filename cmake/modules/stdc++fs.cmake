dsopp_define_interface_target(stdc++fs)

if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU" AND CMAKE_CXX_COMPILER_VERSION VERSION_LESS 9)
  target_link_libraries(stdc++fs INTERFACE stdc++fs)
endif()

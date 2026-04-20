find_package(GTest REQUIRED CONFIG)

dsopp_define_interface_target(gtest GTest::gtest)
dsopp_define_interface_target(gtest_main GTest::gtest_main)
dsopp_define_interface_target(gmock GTest::gmock)
dsopp_define_interface_target(gmock_main GTest::gmock_main)

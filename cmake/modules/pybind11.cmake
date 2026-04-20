set(PYBIND11_FINDPYTHON ON)
find_package(Python3 REQUIRED COMPONENTS Interpreter Development.Module)
find_package(pybind11 REQUIRED CONFIG)

if(NOT TARGET pybind11::pybind11)
  message(FATAL_ERROR "Unable to locate pybind11::pybind11 from the installed pybind11 package")
endif()

dsopp_define_interface_target(pybind11 pybind11::pybind11)

find_package(OpenCV REQUIRED COMPONENTS
             core
             features2d
             highgui
             imgcodecs
             imgproc
             video
             videoio)

dsopp_define_interface_target(opencv)
set_target_properties(opencv PROPERTIES
                      INTERFACE_INCLUDE_DIRECTORIES "${OpenCV_INCLUDE_DIRS}"
                      INTERFACE_LINK_LIBRARIES "${OpenCV_LIBS}")

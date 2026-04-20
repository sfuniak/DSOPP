find_package(OpenCV REQUIRED COMPONENTS
             core
             flann
             imgproc
             intensity_transform
             ml
             photo
             plot
             quality
             reg
             surface_matching
             alphamat
             features2d
             fuzzy
             hfs
             img_hash
             imgcodecs
             saliency
             videoio
             calib3d
             highgui
             objdetect
             rapid
             shape
             video
             videostab
             xfeatures2d
             ximgproc
             bgsegm
             ccalib
             dpm
             gapi
             optflow
             sfm
             stitching
             superres
             tracking
             stereo)

dsopp_define_interface_target(opencv)
set_target_properties(opencv PROPERTIES
                      INTERFACE_INCLUDE_DIRECTORIES "${OpenCV_INCLUDE_DIRS}"
                      INTERFACE_LINK_LIBRARIES "${OpenCV_LIBS}")

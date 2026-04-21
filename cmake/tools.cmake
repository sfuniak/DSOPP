##########################
#        Doxygen         #
##########################
if (BUILD_DOC)
    find_package(Doxygen
            REQUIRED dot
            OPTIONAL_COMPONENTS mscgen dia)

    set(DOXYGEN_IN ${CMAKE_CURRENT_SOURCE_DIR}/docs/Doxyfile.in)
    set(DOXYGEN_OUT ${CMAKE_CURRENT_BINARY_DIR}/Doxyfile)

    configure_file(${DOXYGEN_IN} ${DOXYGEN_OUT} @ONLY)
    message("Doxygen build started")

    add_custom_target(doc_doxygen ALL
            COMMAND ${DOXYGEN_EXECUTABLE} ${DOXYGEN_OUT}
            WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
            COMMENT "Generating API documentation with Doxygen"
            VERBATIM )
endif()

##############################
#   clang and cmake format   #
##############################
if (CHECK_FORMAT)
    find_program(UV_EXECUTABLE uv REQUIRED)

    file(
        GLOB_RECURSE DSOPP_CMAKE_FILES
        LIST_DIRECTORIES false
        CONFIGURE_DEPENDS
        "${CMAKE_CURRENT_SOURCE_DIR}/src/CMakeLists.txt"
        "${CMAKE_CURRENT_SOURCE_DIR}/test/CMakeLists.txt"
        "${CMAKE_CURRENT_SOURCE_DIR}/pydsopp/CMakeLists.txt")

    add_custom_target(
            format_cmake
            COMMAND
                ${UV_EXECUTABLE} run --project ${CMAKE_CURRENT_SOURCE_DIR}/tools
                cmake-format -i ${CMAKE_CURRENT_SOURCE_DIR}/CMakeLists.txt
                ${DSOPP_CMAKE_FILES}
            WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
            COMMENT "Auto-formatting CMake files via tools/pyproject.toml"
            VERBATIM
    )

    add_custom_target(
            check_format
            COMMAND
                ${UV_EXECUTABLE} run --project ${CMAKE_CURRENT_SOURCE_DIR}/tools
                run-clang-format -r
                ${CMAKE_CURRENT_SOURCE_DIR}/src
                ${CMAKE_CURRENT_SOURCE_DIR}/test
                ${CMAKE_CURRENT_SOURCE_DIR}/pydsopp
            COMMAND
                ${UV_EXECUTABLE} run --project ${CMAKE_CURRENT_SOURCE_DIR}/tools
                cmake-format --check ${CMAKE_CURRENT_SOURCE_DIR}/CMakeLists.txt
                ${DSOPP_CMAKE_FILES}
            COMMAND
                ${UV_EXECUTABLE} run --project ${CMAKE_CURRENT_SOURCE_DIR}/tools
                yapf -d -r ${CMAKE_CURRENT_SOURCE_DIR}/test/pydsopp
            COMMAND
                ${UV_EXECUTABLE} run --project ${CMAKE_CURRENT_SOURCE_DIR}/tools
                yapf -d -r ${CMAKE_CURRENT_SOURCE_DIR}/pydsopp
            WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}
            COMMENT "Checking source formatting via tools/pyproject.toml"
            VERBATIM
    )
endif()


##########################
#   dependencies check   #
##########################
if (DEPENDENCIES_CHECK)
    add_custom_target(
            dependencies_graph ALL
            COMMAND cmake --graphviz=dependencies.dot . ${CMAKE_CURRENT_SOURCE_DIR}
            WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
            COMMENT "Building dependencies graph"
            VERBATIM
    )
    add_custom_target(
            check_dependencies ALL
            COMMAND python3 ${CMAKE_CURRENT_SOURCE_DIR}/tools/check_circular_dependencies.py
            ${CMAKE_CURRENT_BINARY_DIR}/dependencies.dot
            WORKING_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}
            DEPENDS dependencies_graph
            COMMENT "checking dependencies graph"
            VERBATIM
    )
endif()

#############################
#    Compile hidden code    #
#############################
if (COMPILE_HIDDEN_CODE)
    add_compile_definitions(COMPILE_HIDDEN_CODE=true)
else()
    add_compile_definitions(COMPILE_HIDDEN_CODE=false)
endif()

#############################
#    use float precision    #
#############################
if (USE_FLOAT)
    add_compile_definitions(USE_FLOAT=true)
else()
    add_compile_definitions(USE_FLOAT=false)
endif()

function(create_library)
    set(options)
    set(oneValueArgs NAME)
    set(multiValueArgs INCLUDE DEFINITIONS SOURCES DEPENDENCIES)

    cmake_parse_arguments(arg
            "${options}"
            "${oneValueArgs}"
            "${multiValueArgs}"
            ${ARGN})

    message(STATUS "Creating library ${arg_NAME}")

    if (arg_SOURCES)
        add_library(${arg_NAME} ${arg_SOURCES})
    else()
        add_library(${arg_NAME} INTERFACE)
    endif()
    
    target_compile_definitions(${arg_NAME} PRIVATE ${arg_DEFINITIONS})
    target_include_directories(${arg_NAME} PUBLIC ${arg_INCLUDE})
    target_link_libraries(${arg_NAME} PRIVATE ${arg_DEPENDENCIES})
endfunction()

function(create_executable)
    set(options)
    set(oneValueArgs NAME)
    set(multiValueArgs INCLUDE DEFINITIONS SOURCES DEPENDENCIES)

    cmake_parse_arguments(arg
            "${options}"
            "${oneValueArgs}"
            "${multiValueArgs}"
            ${ARGN})

    message(STATUS "Creating executable ${arg_NAME}")
    add_executable(${arg_NAME} ${arg_SOURCES})
    target_compile_definitions(${arg_NAME} PRIVATE ${arg_DEFINITIONS})
    target_include_directories(${arg_NAME} PUBLIC ${arg_INCLUDE})
    target_link_libraries(${arg_NAME} PRIVATE ${arg_DEPENDENCIES})
endfunction()

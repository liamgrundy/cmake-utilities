# cmake-utilities
Utility functions for CMake

## Usage

In the top CMake file of the repository use
```
include(cmake-utilities/utility.cmake)
```

## Examples

Add a library using:
```cmake
create_library(
        NAME my_library
        INCLUDE
            ${PROJECT_SOURCE_DIR}/include/my_library
        DEFINITIONS
            ${LIBRARY_DEFINITIONS}
        SOURCES
            my_library.cpp
            ${LIBRARY_SOURCES}
        DEPENDENCIES
            ${LIBRARY_DEPENDENCIES}
)
```

Add an executable using:
```cmake
create_executable(
        NAME my_executable
        INCLUDE
            ${PROJECT_SOURCE_DIR}/include/include_dirs
        DEFINITIONS
            ${EXECUTABLE_DEFINITIONS}
        SOURCES
            my_executable.cpp
            ${EXECUTABLE_SOURCES}
        DEPENDENCIES
            ${EXECUTABLE_DEPENDENCIES}
)
```

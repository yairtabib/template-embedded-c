cmake_minimum_required(VERSION 3.20)

# Prevent in-source builds
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_BINARY_DIR)
    message(FATAL_ERROR
        "In-source builds are not allowed. "
        "Run: cmake -B build -S .")
endif()

project(myproject
    VERSION 0.1.0
    LANGUAGES C
    DESCRIPTION "Embedded C project"
)

set(CMAKE_C_STANDARD 11)
set(CMAKE_C_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Sanitizer build
option(ENABLE_SANITIZERS "Build with ASan + UBSan" OFF)

add_subdirectory(cmake)
add_subdirectory(src)

enable_testing()
add_subdirectory(tests)

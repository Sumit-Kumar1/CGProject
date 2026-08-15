cmake_minimum_required(VERSION 3.16)
project(CGProject LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Vendored SFML (see libs/SFML, scripts/fetch-sfml.sh). Override with
#   cmake -B build -DSFML_ROOT_DIR=/path/to/SFML
# to use a system install or a different copy instead.
set(SFML_ROOT_DIR "${CMAKE_SOURCE_DIR}/libs/SFML" CACHE PATH "Path to SFML install")
list(APPEND CMAKE_PREFIX_PATH "${SFML_ROOT_DIR}/lib/cmake/SFML")

find_package(SFML 3 COMPONENTS Graphics Window System REQUIRED)

add_executable(CGProject
    src/main.cpp
    src/Hero.cpp
    src/Enemy.cpp
    src/AttackFlash.cpp
)

target_include_directories(CGProject PRIVATE include)
target_link_libraries(CGProject PRIVATE SFML::Graphics SFML::Window SFML::System)

set_target_properties(CGProject PROPERTIES
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}
)

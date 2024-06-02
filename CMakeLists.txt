cmake_minimum_required(VERSION 3.5)

project(CGProject)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)

set(SFML_DIR "./external/SFML-2.6.1/lib/cmake/SFML")

# Output the SFML_DIR to verify it's set correctly
message(STATUS "SFML_DIR set to ${SFML_DIR}")

# Append SFML_DIR to CMAKE_PREFIX_PATH
list(APPEND CMAKE_PREFIX_PATH "${SFML_DIR}")

# Find SFML using the specified SFML_DIR
find_package(SFML 2.6 COMPONENTS graphics window system REQUIRED PATHS ${SFML_DIR} NO_DEFAULT_PATH)

include_directories(include)

# Add executable
add_executable(${PROJECT_NAME} src/main.cpp)

# Link libraries
target_link_libraries(${PROJECT_NAME} sfml-graphics sfml-window sfml-system)
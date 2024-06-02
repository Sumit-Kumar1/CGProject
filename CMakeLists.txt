cmake_minimum_required(VERSION 3.1)

# Set your project name
project(CGProject)

# Specify the C++ standard
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED True)

# Find SFML. If it's not in a standard path, you might need to set SFML_DIR to the cmake folder of SFML
# e.g., set(SFML_DIR "<SFML_INSTALL_PATH>/lib/cmake/SFML")
find_package(SFML 2.5 COMPONENTS graphics window system REQUIRED)

# Add your source files
add_executable(${PROJECT_NAME} src/main.cpp src/AttackFlash.cpp)

# Link SFML to your project
target_link_libraries(${PROJECT_NAME} sfml-graphics sfml-window sfml-system)
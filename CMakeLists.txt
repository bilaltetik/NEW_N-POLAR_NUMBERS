cmake_minimum_required(VERSION 3.20)
project(NEW_N_POLAR_NUMBERS CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")

file(GLOB SOURCES 
    "src/*.cpp"
)

add_executable(app ${SOURCES})

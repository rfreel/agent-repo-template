cmake_minimum_required(VERSION 3.25)
project(example LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_library(example src/example.cpp)
target_include_directories(example PUBLIC include)
target_compile_options(example PRIVATE
  $<$<CXX_COMPILER_ID:GNU,Clang,AppleClang>:-Wall -Wextra -Wpedantic -Werror>
  $<$<CXX_COMPILER_ID:MSVC>:/W4 /WX>)

enable_testing()
add_executable(example_test tests/example_test.cpp)
target_link_libraries(example_test PRIVATE example)
add_test(NAME example_test COMMAND example_test)

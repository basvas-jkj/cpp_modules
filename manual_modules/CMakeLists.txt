cmake_minimum_required (VERSION 3.30)
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

project(cpp_moduly)
include(cpp_moduly.cmake)

add_module(jkj "src/jkj.mpp")
target_sources(jkj PRIVATE "src/jkj_proc.cpp" "src/jkj_func.cpp")
import_module(jkj std)
import_module(jkj_precompiled std)

add_cxx_executable(main "src/main.cpp")
import_module(main jkj)
# Created by Basvas j.k.j <basvas@seznam.cz>
# https://github.com/basvas-jkj/cpp_modules
# Unlicensed <https://unlicense.org>

set(IS_VS OFF)
if (CMAKE_GENERATOR STREQUAL "Visual Studio 17 2022" OR CMAKE_GENERATOR STREQUAL "Visual Studio 18 2026")
	message(WARNING "This script is not designed to be used with „${CMAKE_GENERATOR}“.")
	message(WARNING "If you don't want to use module scanning, use Ninja or other generator.")
	set(IS_VS ON)
	set(CMAKE_CXX_SCAN_FOR_MODULES ON)
else()
	set(CMAKE_CXX_SCAN_FOR_MODULES OFF)
endif()

set(PRECOMPILED_MODULES_DIR "${CMAKE_BINARY_DIR}/precompiled_modules")
file(MAKE_DIRECTORY "${PRECOMPILED_MODULES_DIR}")

function(add_module target module_file)
	set(precompiled_target "${target}_precompiled")
	set(PCM_FILE "${PRECOMPILED_MODULES_DIR}/${target}.pcm")

	add_library("${precompiled_target}" OBJECT "${module_file}")
	target_compile_options("${precompiled_target}" 
		PRIVATE "-xc++-module" "-fmodule-output=${PCM_FILE}"
	)
	add_custom_command(
		OUTPUT "${PCM_FILE}"
  		COMMAND cmake -E touch "${CMAKE_CURRENT_SOURCE_DIR}/${module_file}"
  		VERBATIM
	)
	add_custom_target("${precompiled_target}_pcm" DEPENDS "${PCM_FILE}")
	add_dependencies("${precompiled_target}_pcm" "${precompiled_target}")

	add_library(${target} OBJECT $<TARGET_OBJECTS:${precompiled_target}>)
	target_link_libraries(${target} PRIVATE $<TARGET_OBJECTS:${precompiled_target}>)
	target_compile_options(${target} PRIVATE "-fmodule-file=${target}=${PCM_FILE}")
	add_dependencies(${target} ${precompiled_target}_pcm)
	#add_library(${target} OBJECT)
	#target_link_libraries(${target} "${target}_precompiled")
	#target_compile_options(${target} PRIVATE "-fprebuilt-module-path=${PRECOMPILED_MODULES_DIR}")

	set_target_properties(${target} PROPERTIES PCM_FILE "${PCM_FILE}")

	#import_module(${target} std)
	
endfunction()


function(add_cxx_executable target main_source_file)
	add_executable(${target} ${main_source_file})
	import_module(${target} std)
	
	set(cf "empty")
	get_target_property(co ${target} COMPILE_OPTIONS)
	get_target_property(cs ${target} CXX_STANDARD)
	message("${co}")
	message("${cs}")
	message("${CMAKE_BUILD_TYPE}")
	message("${CMAKE_CXX_FLAGS}")

	string(TOUPPER "${CMAKE_BUILD_TYPE}" bt)
	message("${CMAKE_CXX_FLAGS_${bt}}")
	#target_compile_options(${target} PRIVATE "-fprebuilt-module-path=${PRECOMPILED_MODULES_DIR}")
endfunction()
function(import_module target module)
	get_target_property(PCM_FILE ${module} PCM_FILE)
	target_link_libraries(${target} PRIVATE ${module})
	target_compile_options(${target} PRIVATE "-fmodule-file=${module}=${PCM_FILE}")
	#message("${target} imports ${module} (${PCM_FILE})")
endfunction()

add_module(std "C:/Users/Saša/programy/clang/sysroot/share/libc++/v1/std.cppm")
target_compile_options(std_precompiled PRIVATE "-Wno-reserved-module-identifier")
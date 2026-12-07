cmake_minimum_required(VERSION 3.21)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(NOT DEFINED CMAKE_C_COMPILER)
    set(CMAKE_C_COMPILER clang CACHE FILEPATH "C compiler")
endif()
if(NOT DEFINED CMAKE_CXX_COMPILER)
    set(CMAKE_CXX_COMPILER clang++ CACHE FILEPATH "C++ compiler")
endif()
if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type" FORCE)
endif()

project(lifter LANGUAGES C CXX ASM)

set(LLVM_DIR "/usr/lib/llvm22/lib/cmake/llvm" CACHE PATH "LLVM 22.1 CMake package" FORCE)
set(REMILL_PACKAGE_DIR "/usr/local/lib/cmake/remill" CACHE PATH "Remill CMake package")
set(REMILL_DEPENDENCY_PREFIX "/home/zaizr/opt/remill/dependencies/install" CACHE PATH
    "Pinned Remill dependency installation (XED, Sleigh, glog, gflags)")
set(REMILL_INSTALL_PREFIX "/usr/local" CACHE PATH "Remill library installation")
set(remill_DIR "${REMILL_PACKAGE_DIR}" CACHE PATH "Remill package config directory" FORCE)
set(XED_DIR "${REMILL_DEPENDENCY_PREFIX}/lib/cmake/XED" CACHE PATH "Remill-compatible XED package" FORCE)

list(PREPEND CMAKE_PREFIX_PATH "${REMILL_DEPENDENCY_PREFIX}")

if(NOT EXISTS "${LLVM_DIR}/LLVMConfig.cmake")
    message(FATAL_ERROR "LLVM 22.1 package not found at ${LLVM_DIR}")
endif()
if(NOT EXISTS "${REMILL_PACKAGE_DIR}/remillConfig.cmake")
    message(FATAL_ERROR "Remill package not found at ${REMILL_PACKAGE_DIR}")
endif()
if(NOT EXISTS "${XED_DIR}/XEDConfig.cmake")
    message(FATAL_ERROR "Pinned XED package not found at ${XED_DIR}")
endif()

find_package(LLVM 22.1 REQUIRED CONFIG PATHS "${LLVM_DIR}" NO_DEFAULT_PATH)
if(NOT LLVM_PACKAGE_VERSION VERSION_GREATER_EQUAL "22.1"
   OR LLVM_PACKAGE_VERSION VERSION_GREATER_EQUAL "22.2")
    message(FATAL_ERROR "Expected LLVM 22.1.x, found ${LLVM_PACKAGE_VERSION}")
endif()

find_package(remill CONFIG REQUIRED PATHS "${REMILL_PACKAGE_DIR}" NO_DEFAULT_PATH)
if(NOT TARGET remill OR NOT TARGET XED::XED)
    message(FATAL_ERROR "Remill did not export the expected remill and XED::XED targets")
endif()

get_target_property(_xed_location XED::XED IMPORTED_LOCATION_NOCONFIG)
if(NOT _xed_location)
    get_target_property(_xed_location XED::XED IMPORTED_LOCATION)
endif()
if(NOT _xed_location)
    message(FATAL_ERROR "XED::XED has no imported library location")
endif()
get_target_property(_xed_type XED::XED TYPE)
if(NOT _xed_type STREQUAL "STATIC_LIBRARY")
    message(FATAL_ERROR "Remill requires its pinned static XED library; found ${_xed_type}")
endif()
file(REAL_PATH "${_xed_location}" _xed_real_path)
file(REAL_PATH "${REMILL_DEPENDENCY_PREFIX}" _deps_real_path)
get_target_property(_xed_includes XED::XED INTERFACE_INCLUDE_DIRECTORIES)
if(NOT _xed_includes)
    message(FATAL_ERROR "XED::XED did not export its include directory")
endif()
list(GET _xed_includes 0 _xed_include_dir)
file(REAL_PATH "${_xed_include_dir}" _xed_include_real_path)
file(REAL_PATH "${_deps_real_path}/include" _expected_xed_include_path)
string(FIND "${_xed_real_path}" "${_deps_real_path}/" _xed_is_pinned)
if(NOT _xed_is_pinned EQUAL 0)
    message(FATAL_ERROR "XED::XED resolved outside the pinned dependency prefix: ${_xed_real_path}")
endif()
if(NOT _xed_include_real_path STREQUAL _expected_xed_include_path)
    message(FATAL_ERROR "XED headers resolved outside the pinned dependency prefix: ${_xed_include_real_path}")
endif()
if(_xed_real_path MATCHES "/opt/pin/")
    message(FATAL_ERROR "Pin's XED must not be linked into this Remill build")
endif()
file(STRINGS "${_xed_include_real_path}/xed/xed-build-defines.h" _xed_version_definition
    REGEX "define XED_VERSION ")
if(NOT _xed_version_definition MATCHES "v2025\\.06\\.08")
    message(FATAL_ERROR "Expected Remill-pinned XED v2025.06.08, found: ${_xed_version_definition}")
endif()

get_target_property(_remill_bc_location remill_bc IMPORTED_LOCATION_RELEASE)
if(NOT _remill_bc_location)
    message(FATAL_ERROR "Remill package does not export its release archive")
endif()
file(REAL_PATH "${_remill_bc_location}" _remill_bc_real_path)
file(REAL_PATH "${REMILL_INSTALL_PREFIX}" _remill_real_prefix)
string(FIND "${_remill_bc_real_path}" "${_remill_real_prefix}/" _remill_is_expected)
if(NOT _remill_is_expected EQUAL 0)
    message(FATAL_ERROR "Remill resolved outside ${_remill_real_prefix}: ${_remill_bc_real_path}")
endif()

message(STATUS "LLVM ${LLVM_PACKAGE_VERSION}: ${LLVM_DIR}")
message(STATUS "Remill package: ${remill_DIR}")
message(STATUS "Remill archive: ${_remill_bc_real_path}")
message(STATUS "XED library: ${_xed_real_path}")
message(STATUS "XED headers: ${_xed_include_real_path}")
message(STATUS "XED version: v2025.06.08 (Remill dependency pin)")
message(STATUS "Remill dependency prefix: ${_deps_real_path}")

separate_arguments(LLVM_COMPILE_DEFINITIONS NATIVE_COMMAND "${LLVM_DEFINITIONS}")

add_library(lifter_build_options INTERFACE)
target_compile_features(lifter_build_options INTERFACE cxx_std_23)
target_compile_options(lifter_build_options INTERFACE
    -Wall
    -Wextra
    -Wpedantic
    ${LLVM_COMPILE_DEFINITIONS}
)
if(CMAKE_CXX_COMPILER_ID MATCHES "Clang")
    target_compile_options(lifter_build_options INTERFACE -stdlib=libstdc++)
    target_link_options(lifter_build_options INTERFACE -stdlib=libstdc++)
endif()
target_include_directories(lifter_build_options SYSTEM INTERFACE ${LLVM_INCLUDE_DIRS})
target_include_directories(lifter_build_options INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}")
target_include_directories(lifter_build_options INTERFACE "${CMAKE_CURRENT_SOURCE_DIR}/include")
target_link_libraries(lifter_build_options INTERFACE remill)

add_executable(main
    main.cpp
    lifter.cpp
    optimizer.cpp
    utils.cpp
    passes/InlinerPass.cpp
    passes/InstCombineSpecificPass.cpp
    passes/MemoryConcretizationPass.cpp
    passes/MemoryDependenciesPass.cpp
    passes/MemoryRemoverPass.cpp
    passes/StackLifterPass.cpp
    passes/StateRemoverPass.cpp
    passes/UndefRemoverPass.cpp
    passes/VirtualStackLifterPass.cpp
    passes/InlinerPass.hpp
    passes/InstCombineSpecificPass.hpp
    passes/MemoryConcretizationPass.hpp
    passes/MemoryDependenciesPass.hpp
    passes/MemoryRemoverPass.hpp
    passes/StackLifterPass.hpp
    passes/StateRemoverPass.hpp
    passes/UndefRemoverPass.hpp
    passes/VirtualStackLifterPass.hpp
    passes/ArgumentRecovery.cpp
    passes/ArgumentRecovery.hpp
)
target_link_libraries(main PRIVATE lifter_build_options)
target_precompile_headers(main PRIVATE lifter.hpp optimizer.hpp utils.hpp)

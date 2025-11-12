cmake_minimum_required(VERSION 3.14)
project(school_finance_app LANGUAGES CXX)

set(BINARY_NAME "school_finance_app")
set(APPLICATION_ID "com.example.school_finance_app")

cmake_policy(SET CMP0063 NEW)

set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} /MT")
set(CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG} /MTd")

add_subdirectory("runner")

set(flutter_assemble_args "")
list(APPEND flutter_assemble_args "--define=FLUTTER_TARGET_PLATFORM=windows-x64")

flutter_assemble_and_install_bundle(${BINARY_NAME}
  BUNDLE_SOURCES_DIR "${CMAKE_CURRENT_SOURCE_DIR}/.."
  BUNDLE_DIR "${CMAKE_BINARY_DIR}/bundle"
  INSTALL_BUNDLE_DIR "${CMAKE_INSTALL_PREFIX}"
  FLUTTER_ASSEMBLE_ARGS "${flutter_assemble_args}"
)
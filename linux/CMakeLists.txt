cmake_minimum_required(VERSION 3.10)
project(system_commander LANGUAGES CXX)

set(BINARY_NAME "system_commander")

cmake_policy(SET CMP0063 NEW)

set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")

add_subdirectory("${CMAKE_SOURCE_DIR}/runner" runner_runner)

if(EXISTS "${FLUTTER_EPHEMERAL_DIR}/cpp_client_wrapper")
  add_subdirectory(
    "${FLUTTER_EPHEMERAL_DIR}/cpp_client_wrapper"
    flutter_wrapper
  )
endif()

add_executable(${BINARY_NAME}
  "runner/main.cc"
  "runner/my_application.cc"
)

target_link_libraries(${BINARY_NAME} PRIVATE flutter flutter_wrapper_engine flutter_wrapper_glfw)

target_include_directories(${BINARY_NAME} PRIVATE "runner")

target_compile_definitions(${BINARY_NAME} PRIVATE FLUTTER_DESKTOP)

install(TARGETS ${BINARY_NAME} RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})

list(APPEND flutter_tree
  "${FLUTTER_EPHEMERAL_DIR}/icudtl.dat"
  "${FLUTTER_EPHEMERAL_DIR}/libflutter_linux_gtk.so"
)

install(FILES ${flutter_tree} DESTINATION ${CMAKE_INSTALL_BINDIR})

if(PLUGIN_BUNDLED_LIBRARIES)
  install(FILES ${PLUGIN_BUNDLED_LIBRARIES} DESTINATION ${CMAKE_INSTALL_BINDIR})
endif()

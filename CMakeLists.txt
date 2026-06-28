cmake_minimum_required(VERSION 3.20)

project(Music
    VERSION 1.0
    LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# SDL3
add_subdirectory(external/SDL)

# OpenGL
find_package(OpenGL REQUIRED)

# ImGui
add_library(imgui
    external/imgui/imgui.cpp
    external/imgui/imgui_draw.cpp
    external/imgui/imgui_tables.cpp
    external/imgui/imgui_widgets.cpp
    external/imgui/imgui_demo.cpp

    external/imgui/backends/imgui_impl_sdl3.cpp
    external/imgui/backends/imgui_impl_opengl3.cpp
)

target_include_directories(imgui PUBLIC
    external/imgui
    external/imgui/backends
)

target_link_libraries(imgui PUBLIC
    SDL3::SDL3
    OpenGL::GL
)

add_executable(Music
    src/main.cpp
    src/view/Window.cpp
)

target_include_directories(Music PRIVATE
    include
)

target_link_libraries(Music PRIVATE
    imgui
    SDL3::SDL3
    OpenGL::GL
)

if(WIN32)
    add_custom_command(TARGET Music POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy_if_different
        $<TARGET_FILE:SDL3::SDL3>
        $<TARGET_FILE_DIR:Music>
    )
endif()
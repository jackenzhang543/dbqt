cmake_minimum_required(VERSION 3.21)
project(dragonbones_qt_native LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(Qt6 REQUIRED COMPONENTS Core Gui Quick Qml)
qt_standard_project_setup(REQUIRES 6.5)
qt_policy(SET QTP0004 NEW)

file(GLOB_RECURSE DRAGONBONES_SOURCES CONFIGURE_DEPENDS
    ${CMAKE_CURRENT_SOURCE_DIR}/dragonBones/*.cpp
)

set(APP_SOURCES
    src/main.cpp
    src/DragonBonesItem.h
    src/DragonBonesItem.cpp
    src/QtDragonBonesBackend.h
    src/QtDragonBonesBackend.cpp
    src/RenderData.h
    ${DRAGONBONES_SOURCES}
)

qt_add_executable(appdragonbones_qt_native
    ${APP_SOURCES}
)

target_include_directories(appdragonbones_qt_native PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_CURRENT_SOURCE_DIR}/src
    ${CMAKE_CURRENT_SOURCE_DIR}/dragonBones
    ${CMAKE_CURRENT_SOURCE_DIR}/dragonBones/src
    ${CMAKE_CURRENT_SOURCE_DIR}
)



if(MINGW)
    target_compile_options(appdragonbones_qt_native PRIVATE
        -Wno-deprecated-declarations
    )
endif()

target_link_libraries(appdragonbones_qt_native PRIVATE
    Qt6::Core
    Qt6::Gui
    Qt6::Quick
    Qt6::Qml
)

qt_add_resources(appdragonbones_qt_native "dragonbones_assets"
    PREFIX "/dragonbones"
    FILES
        samples/XingXiang_ske.json
        samples/XingXiang_tex.json
        samples/XingXiang_tex.png
)

qt_add_qml_module(appdragonbones_qt_native
    URI Legend.DragonBones
    VERSION 1.0
    QML_FILES
        qml/Main.qml
)

install(TARGETS appdragonbones_qt_native
    BUNDLE DESTINATION .
    RUNTIME DESTINATION bin
)

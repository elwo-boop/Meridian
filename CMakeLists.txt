cmake_minimum_required(VERSION 3.23)

file(READ "VERSION.txt" MERIDIAN_VERSION)
string(STRIP "${MERDIAN_VERSION}" MERIDIAN_VERSION)

project(
    MeridianApp 
    VERSION "${MERIDIAN_VERSION}"
    DESCRIPTION "Meridian Description"
    LANGUAGES CXX
)

set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_VISIBILITY_PRESET hidden)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

list(APPEND CMAKE_PREFIX_PATH "${CMAKE_CURRENT_SOURCE_DIR}/libs/install")

# packages 
find_package(Qt6 REQUIRED COMPONENTS Quick Location Positioning REQUIRED)
find_package(QMapLibre REQUIRED COMPONENTS Location REQUIRED)

qt_standard_project_setup(REQUIRES 6.10)
qt_add_executable(MeridianApp main.cpp)

qt_add_qml_module(MeridianApp
    URI Meridian 
    VERSION 0.1
    QML_FILES
        ui/Main.qml
    RESOURCES
        styles/minimal_dark.json
        resources/artcc_boundaries.geojson
        resources/artcc_centroids.geojson
)

if(UNIX AND NOT APPLE)
    target_link_options(MeridianApp PRIVATE "-Wl,--disable-new-dtags")
endif()

target_compile_definitions(MeridianApp 
    PRIVATE
        MAPLIBRE_QML_PATH=\"${CMAKE_CURRENT_SOURCE_DIR}/libs/install/qml\"
        MAPLIBRE_PLUGIN_PATH=\"${CMAKE_CURRENT_SOURCE_DIR}/libs/install/plugins\"
)

# link against the Qt6 Quick graphics library
target_link_libraries(MeridianApp
    PRIVATE
        Qt6::Quick
        Qt6::Location
        Qt6::Positioning
        QMapLibre::Core
        QMapLibre::Location
)

qmaplibre_location_setup_plugins(MeridianApp)

import QtQuick
import QtQuick.Controls 
import QtLocation
import QtPositioning

ApplicationWindow {
    width: 1280
    height: 720
    visible: true
    title: "Meridian"
    color: "#121212"

    Plugin {
        id: mapPlugin
        name: "maplibre"

        PluginParameter {
            name: "maplibre.map.styles"
            value: "https://demotiles.maplibre.org/style.json"
        }
    }

    Map {
        anchors.fill: parent
        plugin: mapPlugin
        zoomLevel: 3
        center: QtPositioning.coordinate(0.0, 0.0)
    }
}

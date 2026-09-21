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
            value: Qt.resolvedUrl("qrc:/qt/qml/Meridian/styles/minimal_dark.json")
        }
    }

    Map {
        id: map
        anchors.fill: parent
        plugin: mapPlugin
        center: QtPositioning.coordinate(39.8283, -98.5795)
        minimumZoomLevel: 4.5
        maximumZoomLevel: 18.0

        readonly property double minLat: 25.0
        readonly property double maxLat: 50.0
        readonly property double minLon: -125.0
        readonly property double maxLon: -66.0

        function clampViewBounds() {
            let lat = map.center.latitude
            let lon = map.center.longitude
            
            if (lat > maxLat) { lat = maxLat }
            if (lat < minLat) { lat = minLat }

            if (lon > maxLon) { lon = maxLon }
            if (lon < minLon) { lon = minLon }

            if (lat != map.center.latitude || lon != map.center.longitude) {
                map.center = QtPositioning.coordinate(lat, lon)
            }
        }
        
        onCenterChanged: {
            clampViewBounds()
        }

        onZoomLevelChanged: {
            console.log("Zoom: ", map.zoomLevel)
        }
        
        WheelHandler {
            id: wheel
            acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad

            readonly property double zoomSpeed: 1200.0
            onWheel: (event) => {
                let cursorPixelPos = Qt.point(event.x, event.y)
                let cursorCoord = map.toCoordinate(cursorPixelPos, false)

                let delta = event.angleDelta.y / zoomSpeed
                let targetZoom = map.zoomLevel + delta
                targetZoom = Math.max(map.minimumZoomLevel, 
                             Math.min(map.maximumZoomLevel, targetZoom))

                if (targetZoom != map.zoomLevel) {
                    map.zoomLevel = targetZoom
                    
                    map.alignCoordinateToPoint(cursorCoord, cursorPixelPos)
                }
                event.accepted = true
            }
        }

        DragHandler {
            id: drag
            target: null
            onTranslationChanged: (delta) => map.pan(-delta.x, -delta.y)
        }
    }

    Rectangle {
        id: warningBadge
        
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.margins: 6
        
        width: warningText.width + 24
        height: warningText.height + 8
        
        color: "#CC11151C"
        border.color: "#ff4444"
        border.width: 1
        radius: 4
        
        Text {
            id: warningText
            anchors.centerIn: parent
            anchors.verticalCenterOffset: 1
            text: "NOT FOR NAVIGATIONAL USE"
            color: "#ff4444"
            font.pixelSize: 8
            font.bold: true
            font.letterSpacing: 1.0
        }
    }
}

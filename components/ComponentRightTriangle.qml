import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Shapes

Item {
    id: root

    property var color: theme.colors.bg

    implicitWidth: 10
    implicitHeight: 10

    Shape {
        anchors.centerIn: parent

        implicitWidth: root.width
        implicitHeight: root.implicitHeight
        
        ShapePath {
            fillColor: root.color
            strokeColor: "transparent"

            PathLine { x: 0; y: 0 }
            PathLine { x: root.implicitWidth; y: 0 }
            PathLine { x: 0; y: root.implicitHeight }
        }
    }
}
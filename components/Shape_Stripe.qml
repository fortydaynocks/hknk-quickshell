import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Shapes

Item {
    id: root

    property var color: theme.colors.bg
    property var borderWidth: strokeWidth * 2
    property var gapWidth: borderWidth * 4

    implicitWidth: 20
    implicitHeight: 20

    clip: true

    Repeater {
        model: (root.width * 2) / root.gapWidth

        Shape {
            id: shape
            anchors.fill: parent

            ShapePath {
                id: path

                strokeWidth: root.borderWidth
                strokeColor: color
                fillColor: "transparent"

                startX: (-root.width) + (modelData * root.gapWidth * strokeWidth) + root.borderWidth; startY: 0

                PathLine { relativeX: root.width; relativeY: root.height }
                PathMove { relativeX: gapWidth; relativeY: 0 }
            }
        }
    }
}
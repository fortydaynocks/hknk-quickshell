import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Shapes

Item {
    id: root

    property var color: theme.colors.bg
    property var borderWidth: strokeWidth * 2
    property var borderLength: strokeWidth * 2

    implicitWidth: 20
    implicitHeight: 20

    clip: true

    Shape {
        id: shape
        anchors.fill: parent

        ShapePath {
            id: path

            strokeWidth: borderWidth
            strokeColor: color
            fillColor: "transparent"

            startX: 0; startY: 0
            PathLine { relativeX: root.borderLength; relativeY: 0 }

            PathMove { relativeX: root.width - (root.borderLength * 2); relativeY: 0 }

            PathLine { relativeX: root.borderLength; relativeY: 0 }
            PathLine { relativeX: 0; relativeY: root.borderLength }

            PathMove { relativeX: 0; relativeY: root.height - (root.borderLength * 2) }

            PathLine { relativeX: 0; relativeY: root.borderLength }
            PathLine { relativeX: -root.borderLength; relativeY: 0 }

            PathMove { relativeX: -(root.width - (root.borderLength * 2)); relativeY: 0 }

            PathLine { relativeX: -root.borderLength; relativeY: 0 }
            PathLine { relativeX: 0; relativeY: -root.borderLength }

            PathMove { relativeX: 0; relativeY: -(root.height - (root.borderLength * 2)) }

            PathLine { relativeX: 0; relativeY: -root.borderLength }
        }
    }
}
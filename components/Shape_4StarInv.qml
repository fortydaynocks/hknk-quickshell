import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Shapes

Item {
    id: root

    property var color: theme.colors.bg
    property var borderWidth: 1

    implicitWidth: 20
    implicitHeight: 20

    clip: true

    Shape {
        anchors.fill: parent

        ShapePath {
            id: path

            property var distX: root.width / 2
            property var distY: root.height / 2
            property var dir: PathArc.Counterclockwise

            strokeWidth: borderWidth
            strokeColor: color
            fillColor: color

            startX: 0; startY: distY
            PathArc { relativeX: path.distX; relativeY: -path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
            PathArc { relativeX: path.distX; relativeY: path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
            PathArc { relativeX: -path.distX; relativeY: path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
            PathArc { relativeX: -path.distX; relativeY: -path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }

            PathArc { relativeX: path.distX; relativeY: path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
            PathArc { relativeX: path.distX; relativeY: -path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
            PathArc { relativeX: -path.distX; relativeY: -path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
            PathArc { relativeX: -path.distX; relativeY: path.distY; radiusX: path.distX; radiusY: path.distY; direction: PathArc.Counterclockwise }
        }
    }
}
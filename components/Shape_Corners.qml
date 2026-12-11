import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Shapes

Item {
    id: root

    property var color: theme.colors.bg
    property var borderWidth: strokeWidth * 2

    implicitWidth: 20
    implicitHeight: 20

    clip: true

    Rectangle { anchors.top: root.top; anchors.left: root.left; implicitWidth: borderWidth; implicitHeight: borderWidth; color: root.color }
    Rectangle { anchors.bottom: root.bottom; anchors.left: root.left; implicitWidth: borderWidth; implicitHeight: borderWidth; color: root.color }
    Rectangle { anchors.top: root.top; anchors.right: root.right; implicitWidth: borderWidth; implicitHeight: borderWidth; color: root.color }
    Rectangle { anchors.bottom: root.bottom; anchors.right: root.right; implicitWidth: borderWidth; implicitHeight: borderWidth; color: root.color }
}
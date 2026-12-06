import Quickshell
import Quickshell.Io
import QtQuick

import Quickshell.Networking
import QtQuick.Layouts

Item {
    id: root
    anchors.fill: parent

    z: -1

    Rectangle {
        id: overlay

        anchors.fill: parent
        color: theme.colors.stroke
        visible: false
    }

    MouseArea {
        anchors.fill: overlay

        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: function(mouse) { root.popupOpen = !root.popupOpen }
        onEntered: { overlay.visible = true }
        onExited: { overlay.visible = false }
    }

    PopupWindow {
        id: popup

        anchor.window: panel
        mask: Region { item: popupRect }

        implicitWidth: 100
        implicitHeight: root.height
        visible: true

        color: theme.colors.white

        anchor.onAnchoring: {
            anchor.rect.x = panel.itemPosition(root).x + root.width
            anchor.rect.y = panel.itemPosition(root).y
        }
    }
}
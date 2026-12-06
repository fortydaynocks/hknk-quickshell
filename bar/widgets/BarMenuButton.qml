import Quickshell
import Quickshell.Io
import QtQuick

Rectangle {
    id: root

    property bool hovering: false
    property var colorOuter: barRoot.menuOpen ? theme.colors.accent2 : theme.colors.accent
    property var colorInner: barRoot.menuOpen ? theme.colors.bg : theme.colors.bg

    implicitWidth: barSidebar.width
    implicitHeight: barSidebar.width

    color: hovering ? colorInner : colorOuter
    
    Text {
        id: label
        anchors.centerIn: parent
        rotation: barRoot.menuOpen ? 180 : 0

        font.family: theme.font.family
        font.weight: 900
        font.pointSize: 20

        color: hovering ? colorOuter : colorInner

        //text: theme.menuIcon || "?"
        text: "󰧆"

        Behavior on rotation { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
    }

    MouseArea {
        id: volumeScroll
        anchors.fill: parent

        hoverEnabled: true

        onClicked: function(mouse) {
            if (mouse.button == Qt.LeftButton) {
                barRoot.toggleMenu()

            }
        }

        onEntered: { root.hovering = true }
        onExited: { root.hovering = false }
    }
}

import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.menu

Rectangle {
    id: root

    property int thisPage: 1
    property bool isThisPage: thisPage == menuRoot.menuPage
    property bool hovering: false

    property var icon: "󰘁"
    property var title: "PAGE"

    implicitWidth: parent.width
    implicitHeight: isThisPage ? labelTitle.implicitWidth + (padding * 4) : parent.width * 1.5
    
    border.width: 1; border.color: isThisPage && hovering ? theme.colors.white : theme.colors.accent
    color: isThisPage ? (hovering ? theme.colors.white : theme.colors.accent) : (hovering ? theme.colors.accent : theme.colors.bg)
    
    Text {
        id: labelIcon
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
        color: theme.colors.white

        text: icon
        visible: !isThisPage
    }

    Text {
        id: labelTitle

        anchors.centerIn: parent
        rotation: 90

        font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
        color: theme.colors.bg

        text: title
        visible: isThisPage
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: function(mouse) {
            if (mouse.button == Qt.LeftButton) {
                menuRoot.menuPage = thisPage
                
            }
        }

        onEntered: hovering = true
        onExited: hovering = false

    }

    Behavior on implicitHeight { NumberAnimation { duration: 200; easing.type: Easing.OutCirc }}
}
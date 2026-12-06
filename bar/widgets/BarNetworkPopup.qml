import Quickshell
import Quickshell.Io
import QtQuick

import Quickshell.Networking
import QtQuick.Layouts

Item {
    id: root

    property var popupOpen: false

    anchors.fill: parent
    z: -1

    PopupWindow {
        id: popup

        anchor.window: panel
        mask: Region { item: popupRect }

        implicitWidth: layout.implicitWidth + (padding * 2)
        implicitHeight: root.height
        visible: true

        color: "transparent"

        Rectangle {
            id: popupRect

            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter

            implicitWidth: root.popupOpen ? parent.width : 0
            implicitHeight: parent.width
            
            color: hasNetwork ? theme.colors.accent : theme.colors.dark2
            clip: true
            
            RowLayout {
                id: layout

                anchors.verticalCenter: parent.verticalCenter
                spacing: padding
                clip: true

                Rectangle {
                    
                    implicitHeight: popup.height - (strokeWidth * 2)
                    implicitWidth: popupTitle.width + (padding * 4)

                    color: theme.colors.bg

                    Text {
                        id: popupTitle

                        anchors.centerIn: parent
                        font.family: theme.fontBlack; font.weight: 800; font.pointSize: 10
                        color: hasNetwork ? theme.colors.accent : theme.colors.dark2
                        
                        text: "NETWORK"
                    }
                }

                Item { implicitWidth: padding }

                Text {
                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                    color: theme.colors.bg
                    
                    text: networkName
                }

                Text {
                    visible: hasNetwork

                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                    color: theme.colors.bg
                    
                    text: " | "
                }

                Text {
                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                    color: theme.colors.bg
                    
                    text: ConnectionState.toString(network.state).toUpperCase() || "DISCONNECTED"
                }
            }

            Behavior on implicitWidth {
                NumberAnimation { duration: 200; easing.type: Easing.OutCirc }
            }
            

        }

        anchor.onAnchoring: {
            anchor.rect.x = panel.itemPosition(root).x + root.width
            anchor.rect.y = panel.itemPosition(root).y
        }
    }


    Rectangle {
        id: overlay

        anchors.fill: parent
        color: theme.colors.dark2
        visible: false
    }

    MouseArea {
        anchors.fill: parent

        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: function(mouse) { root.popupOpen = !root.popupOpen }
        onEntered: { overlay.visible = true }
        onExited: { overlay.visible = false }
    }
}
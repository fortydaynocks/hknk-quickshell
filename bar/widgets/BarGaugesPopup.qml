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

            color: theme.colors.accent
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

                        color: theme.colors.accent
                        
                        text: "TELEMETRY"
                    }
                }

                Item { implicitWidth: padding }

                ColumnLayout {
                    spacing: padding
                    Layout.alignment: Qt.AlignVCenter

                    RowLayout {
                        Rectangle {
                            implicitWidth: volumeMuted ? parent.height : 0
                            implicitHeight: parent.height

                            color: theme.colors.bg
                            visible: volumeMuted

                            Text {
                                anchors.centerIn: parent
                                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                                color: theme.colors.accent

                                text: "󱎘"
                            }

                            Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                        }

                        Text {
                            font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                            color: theme.colors.bg

                            text: volumeMuted ? "AUDIO MUTED" : "VOLUME | " + volumeValue + "%"
                        } 
                    }
                            
                    Text {
                        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                        color: theme.colors.bg

                        text: "RAM | " + root.memoryFree + " GB LEFT"
                    }   
                }

                Item { implicitWidth: padding * 8 }

                ColumnLayout {
                    spacing: padding

                    Rectangle {
                        implicitWidth: 120
                        implicitHeight: popup.height * 0.125

                        color: theme.colors.bg
                        opacity: volumeMuted ? 0.2 : 1

                        Rectangle {
                            anchors.left: parent.left
                            implicitWidth: volumeMuted ? 0 : parent.width * (volumeValue / 100)
                            implicitHeight: parent.height

                            color: theme.colors.accent2

                            Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                        }

                        Behavior on opacity { NumberAnimation { duration: 400; easing.type: Easing.OutCirc } }
                    }

                    Item { implicitHeight: popup.height * 0.125 }

                    Rectangle {
                        implicitWidth: 120
                        implicitHeight: popup.height * 0.125

                        color: theme.colors.bg

                        Rectangle {
                            anchors.left: parent.left
                            implicitWidth: parent.width * ((memoryTotal - memoryFree) / memoryTotal)
                            implicitHeight: parent.height

                            color: theme.colors.accent2

                            Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                        }
                    }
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
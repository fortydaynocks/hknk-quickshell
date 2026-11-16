import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

Item {
    id: root
    anchors.fill: parent

    property bool hovering: false

    RowLayout {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        
        implicitWidth: parent.width
        implicitHeight: parent.height

        spacing: padding * 2

        Rectangle {
            implicitWidth: strokeWidth
            implicitHeight: parent.height
            
            color: !(shellRoot.network == "no network...") ? theme.colors.accent2 : theme.colors.dark3
        }
        
        Text {
            font: normalFont
            color: theme.colors.accent
            
            text: " 󰖩 NETWORK"
        }

        Text {
            Layout.fillWidth: true
            font: normalFont
            color: !(shellRoot.network == "no network...") ? theme.colors.accent2 : theme.colors.dark3
            
            text: shellRoot.censorWifiName ? "*****" : shellRoot.network
        }

        Rectangle {
            Layout.alignment: Qt.AlignRight

            implicitWidth: modifyText.implicitWidth + (padding * 2)
            implicitHeight: parent.height

            color: hovering ? theme.colors.accent : theme.colors.dark1
            
            Text {
                id: modifyText
                anchors.centerIn: parent

                font: normalFont
                color: hovering ? theme.colors.accent2 : theme.colors.accent
                
                text: "MODIFY"
            }

            MouseArea {
                id: volumeScroll
                anchors.fill: parent

                hoverEnabled: true

                onClicked: function(mouse) {
                    if (mouse.button == Qt.LeftButton) {
                        shellRoot.cmd("./networkmanager_dmenu")

                    }
                }

                onEntered: {
                    root.hovering = true

                }

                onExited: {
                    root.hovering = false

                }
            }
        }
    }

}
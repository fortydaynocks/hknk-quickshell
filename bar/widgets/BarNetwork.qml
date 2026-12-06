import Quickshell
import Quickshell.Io
import QtQuick

import Quickshell.Networking
import QtQuick.Layouts

Rectangle {
    id: root

    property var popupOpen: false

    property var networkDevice: {
        for (let foundNetworkDevice of Networking.devices.values) {
            if (foundNetworkDevice.connected == true) {
                return foundNetworkDevice
            }
        }
    }
    property var network: {
        for (let foundNetwork of networkDevice.networks.values) {
            if (foundNetwork.connected == true) {
                return foundNetwork
            }
        }
    }
    property bool hasNetwork: Networking.connectivity != (NetworkConnectivity.None || NetworkConnectivity.Unknown)
    property string networkName: network.name || "no network..."
    //property string networkItem: {
        //let strength = Networking.connectivity
    //}

    property bool panelOpen: false

    implicitWidth: barSize
    implicitHeight: barSize

    color: "transparent"

    Component.onCompleted: {console.log( network.name || "no network..." )}

    Rectangle {
        id: overlay

        anchors.fill: parent
        color: theme.colors.stroke
        visible: false
    }

    Text {
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
        color: hasNetwork ? theme.colors.accent : theme.colors.dark2
        
        text: "󰤨"
    }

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
            
            color: hasNetwork ? theme.colors.accent : theme.colors.stroke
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
                        color: hasNetwork ? theme.colors.accent : theme.colors.stroke
                        
                        text: "NETWORK"

                        Component.onCompleted: {
                            console.log(font.family)
                        }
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

            //Text {
            //    anchors.right: parent.right
            //    anchors.verticalCenter: parent.verticalCenter

            //    font.family: theme.font.family
            //    font.weight: 900
            //    font.pointSize: 40

            //    color: theme.colors.bg
            //    opacity: 0.2
                
            //    text: "󰦸󰦸 "
            //}
        }

        

        anchor.onAnchoring: {
            anchor.rect.x = panel.itemPosition(root).x + root.width
            anchor.rect.y = panel.itemPosition(root).y
        }
    }

    MouseArea {
        anchors.fill: parent

        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton

        onClicked: function(mouse) { root.popupOpen = !root.popupOpen }
        onEntered: { overlay.visible = true }
        onExited: { overlay.visible = false }
    }

    Process {
        id: processNet

        command: ["sh", "-c", "nmcli device show | awk 'NR==6 {print $2}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: {
                if (text.trim() == "lo") {
                    networkName = "no network..."
                    //hasNetwork = false
                } else {
                    networkName = text.trim()
                    //hasNetwork = true
                }
            }
        }
    }

    Timer { interval: 1000; running: true; repeat: true; onTriggered: {
        processNet.running = true
        }
    }
}
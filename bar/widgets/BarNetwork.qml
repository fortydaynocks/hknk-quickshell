import Quickshell
import Quickshell.Io
import QtQuick

import Quickshell.Networking
import QtQuick.Layouts

Rectangle {
    id: root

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

    Text {
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
        color: hasNetwork ? theme.colors.accent : theme.colors.dark2
        
        text: "󰤨"
    }

    PopupWindow {
        id: popup

        anchor.window: panel
        anchor.rect.x: panel.itemPosition(root).x
        anchor.rect.y: panel.itemPosition(root).y

        implicitWidth: layout.implicitWidth + (padding * 2)
        implicitHeight: root.height
        visible: false

        color: "transparent"

        Rectangle {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter

            implicitWidth: parent.width
            implicitHeight: parent.width
            
            color: hasNetwork ? theme.colors.accent2 : theme.colors.stroke
            clip: true

            Item {
                anchors.fill: parent
                anchors.margins: padding

                RowLayout {
                    id: layout

                    anchors.verticalCenter: parent.verticalCenter
                    spacing: padding * 2
                    clip: true

                    Text {
                        font.family: theme.font.family
                        font.weight: 900
                        font.pointSize: 10

                        color: theme.colors.bg
                        
                        text: "󰤨"
                    }

                    Text {
                        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                        color: theme.colors.bg
                        
                        text: networkName
                    }

                    Text {
                        visible: hasNetwork

                        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                        color: theme.colors.bg
                        opacity: 0.5
                        
                        text: " | "
                    }

                    Text {
                        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                        color: theme.colors.bg
                        
                        text: ConnectionState.toString(network.state).toUpperCase() || "DISCONNECTED"
                    }
                }

                Text {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter

                    font.family: theme.font.family
                    font.weight: 900
                    font.pointSize: 40

                    color: theme.colors.bg
                    opacity: 0.2
                    
                    text: "󰦸󰦸 "
                }
            }

            Behavior on implicitWidth {
                NumberAnimation { duration: 500; easing.type: Easing.OutCirc }
            }
        }

        anchor.onAnchoring: {
            anchor.rect.x = panel.itemPosition(root).x
            anchor.rect.y = panel.itemPosition(root).y
        }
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

    SequentialAnimation {
        id: menuOpen

        PropertyAction { target: popup; property: "visible"; value: true }
    }

    SequentialAnimation {
        id: menuClose



    }
}
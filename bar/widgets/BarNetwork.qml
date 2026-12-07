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

    implicitWidth: barSize
    implicitHeight: barSize

    color: "transparent"

    BarNetworkPopup { id: popup }

    Text {
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 10
        color: hasNetwork ? theme.colors.accent : Qt.darker(theme.colors.accent, 3)
        
        text: "󰤨"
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
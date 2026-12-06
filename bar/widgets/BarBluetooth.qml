import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

import Quickshell.Bluetooth

Rectangle {
    id: root

    property var btDevices: Bluetooth.devices.values
    property var btDeviceNames: ""
    property bool hasDevices: btDeviceNames != ""

    implicitWidth: barSize
    implicitHeight: barSize

    color: "transparent"

    Text {
        id: label
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 12.5
        color: hasDevices ? theme.colors.accent : theme.colors.dark2
        
        text: "󰂯"
    }

    BarBluetoothPopup { id: popup }

    function updateDevices() {
        {
            let names = []
            let nameString = ""

            for (let device of btDevices) {
                if (device.name != null && device.connected) {
                    names.push(device.name)

                }
            }

            for (let nameIndex in names) {
                if (nameIndex == 0) {
                    nameString += names[nameIndex]

                } else {
                    nameString += " | " + names[nameIndex]
                }

            }

            btDeviceNames = nameString
        }
    }

    Timer {
        interval: 500
        running: true
        repeat: true

        onTriggered: { updateDevices() }
    }
}
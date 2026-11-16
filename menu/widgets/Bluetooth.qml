import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

Item {
    id: root
    anchors.fill: parent

    property real scrollFactor: 10
    property int pauseFactor: 2
    property bool hovering: false

    property var btDeviceNames: ""
    property bool hasDevices: btDeviceNames != ""

    RowLayout {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        
        implicitWidth: parent.width
        implicitHeight: parent.height

        spacing: padding * 2

        Rectangle {
            implicitWidth: strokeWidth
            implicitHeight: parent.height
            
            color: hasDevices ? theme.colors.accent2 : theme.colors.dark2
        }
        
        Text {
            font: normalFont
            color: hasDevices ? theme.colors.accent : theme.colors.dark2
            
            text: " 󰂯 BLUETOOTH"
        }

        Item {
            Layout.fillWidth: true
            implicitHeight: parent.height

            clip: true

            Text {
                id: btLabel

                property var lengthDifference: (parent.width - implicitWidth) || 0

                anchors.verticalCenter: parent.verticalCenter

                font: normalFont
                color: hasDevices ? theme.colors.accent2 : theme.colors.dark2
                
                text: hasDevices ? btDeviceNames : "no devices..."

                Timer {
                    interval: 1000
                    running: true
                    repeat: true

                    onTriggered: {
                        btLabel.lengthDifference = btLabel.parent.width - btLabel.implicitWidth || 200

                    }
                }

                onLengthDifferenceChanged: {
                    if (lengthDifference < 0 )  {
                        scrollAnim.restart()
                    } else {
                        btLabel.x = 0
                        scrollAnim.stop()
                    }
                }

                SequentialAnimation {
                    id: scrollAnim
                    running: true
                    loops: Animation.Infinite

                    NumberAnimation { target: btLabel; property: "x"; from: 0; to: btLabel.lengthDifference; duration: Math.abs(btLabel.lengthDifference) * scrollFactor; easing.type: Easing.Linear }
                    PauseAnimation { duration: root.pauseFactor * 1000 }
                    NumberAnimation { target: btLabel; property: "x"; from: btLabel.lengthDifference; to: 0; duration: Math.abs(btLabel.lengthDifference) * scrollFactor; easing.type: Easing.Linear }
                    PauseAnimation { duration: root.pauseFactor * 1000 }
                }
            }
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
                        shellRoot.cmd("DMENU_BLUETOOTH_LAUNCHER=fuzzel dmenu-bluetooth")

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

            console.log(btDeviceNames)
            btDeviceNames = nameString
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: { updateDevices() }
    }
}
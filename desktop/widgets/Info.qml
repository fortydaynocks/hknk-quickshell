
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

import Quickshell.Hyprland
import Quickshell.Services.Pipewire

ColumnLayout {
    id: root
    spacing: padding

    Connections {
        id: colorCheck

        property var isMyAreaBright: false
        property var threshold: 0.6
        property var darkColor: isMyAreaBright ? theme.colors.accent2 : theme.colors.bg
        property var brightColor: isMyAreaBright ? theme.colors.bg : theme.colors.accent2
        
        target: wallpaperSampler;

        function onPaint() {
            isMyAreaBright = wallpaperSampler.getAreaBrightness(root) >= threshold
        }
    }

    RowLayout {
        Layout.alignment: Qt.AlignRight
        spacing: padding

        Rectangle {
            id: onlineLight

            Layout.alignment: Qt.AlignHCenter

            implicitWidth: 5
            implicitHeight: 5

            color: theme.colors.accent

            SequentialAnimation {
                loops: Animation.Infinite

                PropertyAction {
                    target: onlineLight
                    property: "opacity"
                    
                    value: 0
                }

                PauseAnimation { duration: 1000 }

                PropertyAction {
                    target: onlineLight
                    property: "opacity"
                    
                    value: 1
                }

                PauseAnimation { duration: 1000 }

                Component.onCompleted: start()
            }
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor

            text: "ONLINE"
        }
    }

    RowLayout {
        Layout.alignment: Qt.AlignRight
        spacing: padding

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor
            opacity: 0.5

            text: processUsername.value

            Process {
                id: processUsername

                property var value: ""

                command: ["whoami"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processUsername.value = text.trim().toUpperCase()
                }
            }
        }

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor
            opacity: 0.5

            text: "@"
        }

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor
            opacity: 0.5

            text: processHostname.value

            Process {
                id: processHostname

                property var value: ""

                command: ["hostname"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processHostname.value = text.trim().toUpperCase()
                }
            }
        }
    }

    Text {
        Layout.alignment: Qt.AlignRight
        
        font.family: theme.font.family
        font.weight: 100
        font.pointSize: 10

        color: colorCheck.brightColor
        opacity: 0.5

        text: "> PRESS <b>SUPER + M</b> FOR THE MENU"
    }
}
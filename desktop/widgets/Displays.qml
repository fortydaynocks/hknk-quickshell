
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

import Quickshell.Hyprland

ColumnLayout {
    id: root
    spacing: padding

    Connections {
        id: colorCheck

        property var isMyAreaBright: false
        property var threshold: 0.6
        property var darkColor: isMyAreaBright ? theme.colors.accent2 : theme.colors.bg
        property var brightColor: isMyAreaBright ? theme.colors.bg : theme.colors.accent
        property var brightColor2: isMyAreaBright ? theme.colors.dark2 : theme.colors.accent2
        
        target: wallpaperSampler;

        function onPaint() {
            isMyAreaBright = wallpaperSampler.getAreaBrightness(root) >= threshold
        }
    }

    RowLayout {
        spacing: padding * 2

        Repeater {
            model: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

            Rectangle {
                id: rec

                property var id: Hyprland.focusedWorkspace.name[modelData]
                property var workspaceData: Hyprland.workspaces.values.find(w => w.id == modelData)
                property bool isThisWindow: Hyprland.focusedWorkspace.name ? modelData == Hyprland.focusedWorkspace.name : false

                implicitWidth: 8
                implicitHeight: 8

                rotation: 45
                color: isThisWindow ? colorCheck.brightColor2 : (workspaceData ? colorCheck.brightColor : "transparent")

                Rectangle { anchors.top: parent.top; implicitWidth: parent.width; implicitHeight: 1
                    color: isThisWindow ? colorCheck.brightColor2 : colorCheck.brightColor
                }

                Rectangle { anchors.bottom: parent.bottom; implicitWidth: parent.width; implicitHeight: 1
                    color: isThisWindow ? colorCheck.brightColor2 : colorCheck.brightColor
                }

                Rectangle { anchors.left: parent.left; implicitWidth: 1; implicitHeight: parent.height
                    color: isThisWindow ? colorCheck.brightColor2 : colorCheck.brightColor
                }

                Rectangle { anchors.right: parent.right; implicitWidth: 1; implicitHeight: parent.height
                    color: isThisWindow ? colorCheck.brightColor2 : colorCheck.brightColor
                }
            }
        }
    }

    RowLayout {
        spacing: padding
        
        Text {
            font.family: theme.font.family
            font.weight: 100
            font.pointSize: 20

            color: colorCheck.brightColor2

            text: "󰦺 DISPLAY "
        }

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 20

            color: colorCheck.brightColor2

            text: Hyprland.monitorFor(desktopPanel.screen).activeWorkspace.id.toString().padStart(3, "0") || "???"
        }
    }

    RowLayout {
        Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor2; text: "◤" }
        Item { Layout.fillWidth: true }
        Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor2; text: "◥" }
    }

    RowLayout {
        spacing: padding

        Item { implicitWidth: padding }

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.darkColor

            text: "SCREEN"

            Rectangle {
                anchors.centerIn: parent
                z: -1

                implicitWidth: parent.width + (padding * 2)
                implicitHeight: parent.height

                color: colorCheck.brightColor2
            }
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor2

            text: desktopPanel.screen.name
        }
    }

    RowLayout {
        spacing: padding

        Item { implicitWidth: padding }

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.darkColor

            text: "MONITOR"

            Rectangle {
                anchors.centerIn: parent
                z: -1

                implicitWidth: parent.width + (padding * 2)
                implicitHeight: parent.height

                color: colorCheck.brightColor2
            }
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor2

            text: desktopPanel.screen.model
        }
    }

    RowLayout {
        spacing: padding

        Item { implicitWidth: padding }
            
        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.darkColor

            text: "SIZE"

            Rectangle {
                anchors.centerIn: parent
                z: -1

                implicitWidth: parent.width + (padding * 2)
                implicitHeight: parent.height

                color: colorCheck.brightColor2
            }
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor2

            text: desktopPanel.screen.width.toString() + "P  " + desktopPanel.screen.height.toString() + "P"
        }
    }

    RowLayout {
        Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor2; text: "◣" }
        Item { Layout.fillWidth: true }
        Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor2; text: "◢" }
    }
}
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.menu.widgets

Item {
    id: menuRoot

    anchors.fill: parent
    clip: true

    ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        
        spacing: padding * 2

        RowLayout {
            spacing: padding

            MenuTime {}
            MenuMedia {}
        }

        RowLayout {
            spacing: padding * 4

            Item {}

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.dark2

                text: "TELEMETRY"
            }

            Rectangle { Layout.fillWidth: true; implicitHeight: strokeWidth; color: theme.colors.dark2 }

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.dark2

                text: "::"
            }

            Item {}
        }

        RowLayout {
            spacing: padding

            Item {}

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent

                text: "| NETWORK :: "
            }

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10; font.letterSpacing: 5
                color: theme.colors.dark2
                opacity: 0.5

                text: "object status"
            }

            Item { Layout.fillWidth: true }

            Text {
                Layout.alignment: Qt.AlignRight

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent2

                text: "VM0276996 |"
            }

            Item {}
        }

        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 20

            color: theme.colors.accent
            
            RowLayout {
                anchors.fill: parent
                spacing: padding * 4

                Item {}

                Text {
                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                    color: theme.colors.bg

                    text: "| NETWORK"
                }

                //Text {
                //    font.family: theme.font.family; font.weight: 900; font.pointSize: 10; font.letterSpacing: 5
                //    color: theme.colors.bg
                //    opacity: 0.25

                //    text: "object status"
                //}

                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: strokeWidth

                    color: theme.colors.bg
                }

                Text {
                    Layout.alignment: Qt.AlignRight

                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                    color: theme.colors.bg

                    text: "VM0276996 |"
                }

                Item {}
            }
        }

        RowLayout {
            spacing: padding

            Item {}

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent

                text: "| BLUETOOTH :: "
            }

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10; font.letterSpacing: 5
                color: theme.colors.dark2
                opacity: 0.5

                text: "object status"
            }

            Item { Layout.fillWidth: true }

            Text {
                Layout.alignment: Qt.AlignRight

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent2

                text: "SOUNDCORE H30I |"
            }

            Item {}
        }
    }
}
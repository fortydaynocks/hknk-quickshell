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
        anchors.bottom: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        
        spacing: padding

        RowLayout {
            spacing: padding

            MenuTime {}
            MenuMedia {}
        }

        RowLayout {
            spacing: padding * 4
            visible: false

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

        Item {
            Layout.fillWidth: true
            implicitHeight: 300 

            Rectangle {
                implicitWidth: parent.width
                implicitHeight: parent.height

                color: theme.colors.dark2
                border.width: strokeWidth
                border.color: theme.colors.dark3

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: padding

                    Rectangle {
                        Layout.alignment: Qt.AlignTop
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

                                text: "◣TELEMETRY◥"
                            }

                            Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: strokeWidth

                                color: theme.colors.bg
                                opacity: 0.25
                            }

                            Item {}
                            
                        }
                    }

                }
            }
        }

        RowLayout {
            spacing: padding

            visible: false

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
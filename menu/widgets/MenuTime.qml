import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

Rectangle {
    id: root

    Layout.fillWidth: true
    implicitHeight: 200

    color: theme.colors.accent

    Item {
        anchors.fill: parent
        anchors.margins: padding

        Text {
            anchors.top: parent.top
            anchors.left: parent.left

            font.family: theme.font.family; font.weight: 900; font.pointSize: 20
            color: theme.colors.bg

            text: "::"
        }

        Text {
            anchors.bottom: parent.bottom
            anchors.right: parent.right

            font.family: theme.font.family; font.weight: 900; font.pointSize: 20
            color: theme.colors.bg

            text: "◢"
        }

        ColumnLayout {
            anchors.top: parent.top
            anchors.right: parent.right
            
            spacing: 0

            Rectangle {
                Layout.alignment: Qt.AlignRight

                implicitWidth: labelDay.width + (padding * 2)
                implicitHeight: labelDay.height

                color: theme.colors.bg

                Text {
                    id: labelDay

                    anchors.centerIn: parent

                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                    color: theme.colors.accent

                    text: Qt.formatDate(clock.date, ":: dddd").toUpperCase() 
                }
            }

            Text {
                Layout.alignment: Qt.AlignRight

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.bg

                text: Qt.formatDate(clock.date, "dd MMMM yyyy").toUpperCase()
            }
            
        }

        Text {
            anchors.bottom: parent.bottom
            anchors.left: parent.left

            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 40
            color: theme.colors.bg

            text: Qt.formatTime(clock.date, "hh:mm")
        }
    }

    

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
        
    }
}
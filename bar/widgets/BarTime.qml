import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Rectangle {
    id: root

    implicitWidth: barSidebar.implicitWidth
    implicitHeight: layout.implicitHeight + (padding * 2)
    
    color: theme.colors.accent

    ColumnLayout {
        id: layout

        anchors.centerIn: parent
        spacing: 0

        Text {
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter

            font.family: theme.font.family; font.weight: 900; font.pointSize: 11
            color: theme.colors.bg

            text: Qt.formatTime(clock.date, "󱑂")
        }

        Text {
            Layout.alignment: Qt.AlignHCenter
            horizontalAlignment: Text.AlignHCenter

            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 11
            color: theme.colors.bg

            text: Qt.formatTime(clock.date, "hh\nmm")
        }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
        
    }
}

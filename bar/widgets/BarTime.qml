import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Rectangle {
    id: root

    implicitWidth: barSidebar.implicitWidth
    implicitHeight: barSidebar.implicitHeight + (padding * 2)
    
    color: theme.colors.accent

    ColumnLayout {
        id: layout

        anchors.centerIn: parent
        spacing: padding

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: theme.colors.bg

            text: Qt.formatTime(clock.date, "hh")
        }

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: theme.colors.bg

            text: Qt.formatTime(clock.date, "mm")
        }

        SystemClock {
            id: clock
            precision: SystemClock.Seconds
            
        }
    }
}

import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

RowLayout {
    id: root
    spacing: padding

    Text {
        font.family: theme.font.family
        font.weight: 900
        font.pointSize: 10

        color: theme.colors.accent2

        text: Qt.formatTime(clock.date, "hh")
    }

    Text {
        font.family: theme.font.family
        font.weight: 400
        font.pointSize: 10

        color: theme.colors.accent2

        text: Qt.formatTime(clock.date, "mm")
    }

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
        
    }
}

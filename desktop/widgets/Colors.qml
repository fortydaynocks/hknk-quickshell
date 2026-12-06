
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

RowLayout {
    id: root
    spacing: padding * 2

    Rectangle {
        implicitHeight: strokeWidth * 2
        implicitWidth: 100

        color: theme.colors.accent
    }

    Rectangle {
        implicitHeight: strokeWidth * 2
        implicitWidth: 100

        color: theme.colors.accent2
    }

    Rectangle {
        implicitHeight: strokeWidth * 2
        implicitWidth: 100

        color: theme.colors.dark3
    }
    
    Rectangle {
        implicitHeight: strokeWidth * 2
        implicitWidth: 100

        color: theme.colors.bg
        opacity: 0.5
    }
}
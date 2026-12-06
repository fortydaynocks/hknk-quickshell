import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.menu.widgets

Item {
    id: menuRoot

    anchors.fill: parent

    ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        
        
        spacing: padding

        RowLayout {
            spacing: padding

            MenuTime {}
            MenuMedia {}
        }

        RowLayout {
            spacing: padding

            Item {}

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.dark2

                text: "TELEMETRY"
            }

            Rectangle { Layout.fillWidth: true; implicitHeight: strokeWidth; color: theme.colors.dark2 }

            Text {
                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent

                text: "::"
            }

            Item {}
        }
    }
}
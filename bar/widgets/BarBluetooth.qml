import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Rectangle {
    id: root

    implicitWidth: barSize
    implicitHeight: barSize

    color: "transparent"
    Text {
        id: label
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 12.5
        color: theme.colors.accent //hasNetwork ? theme.colors.accent : theme.colors.dark2
        
        text: "󰂯"
    }
}
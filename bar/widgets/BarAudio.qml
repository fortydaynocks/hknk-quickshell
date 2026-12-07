import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Rectangle {
    id: root

    property var labelIcon: {
        if (audio_volumeMuted) { return "󰖁" }

        else {
            if (audio_volume >= 20) { return "󰕾" }
            else if (audio_volume > 0) { return "󰖀" }
            else { return "󰝟" }
        }

        return "󰕿"
    }

    implicitWidth: barSize
    implicitHeight: barSize

    color: "transparent"

    Text {
        id: label
        anchors.centerIn: parent

        font.family: theme.font.family; font.weight: 900; font.pointSize: 12.5
        color: audio_volume > 0 ? theme.colors.accent : theme.colors.dark2
        
        text: labelIcon
    }

    //BarBluetoothPopup { id: popup }
}
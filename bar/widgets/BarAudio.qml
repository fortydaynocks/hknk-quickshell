import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Item {
    id: root

    property var usedColor: {
        if (audio_volumeMuted) { return theme.colors.dark2 }
        else if (audio_volume <= 0) { return theme.colors.dark3 }
        return theme.colors.accent
    }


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
    implicitHeight: layout.implicitHeight + (padding * 2)

    ColumnLayout {
        id: layout

        anchors.centerIn: parent
        spacing: 0

        Text {
            id: label
            Layout.alignment: Qt.AlignHCenter

            font.family: theme.font.family; font.weight: 900; font.pointSize: 12.5
            color: usedColor
            
            text: labelIcon
        }

        Text {
            Layout.alignment: Qt.AlignHCenter

            font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
            color: usedColor
            
            text: audio_volumeMuted ? "󱎘" : audio_volume
        }
    }

    //BarBluetoothPopup { id: popup }
}
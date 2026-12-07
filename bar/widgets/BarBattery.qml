import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Services.UPower

Item {
    id: root
    
    visible: battery

    property var usedColor: {
        if ( battery_charging ) { return theme.colors.accent2 }
        else if ( battery_low ) { return theme.colors.critical }
        return theme.colors.accent
    }

    implicitWidth: barSize
    implicitHeight: layout.implicitHeight + (padding * 2)

    ColumnLayout {
        id: layout

        anchors.centerIn: parent
        spacing: 0

        Text {
            Layout.alignment: Qt.AlignHCenter

            font.family: theme.font.family; font.weight: 900; font.pointSize: 10
            color: usedColor
            
            text: {
                if ( battery_charging ) { return "" }
                else if ( battery_low ) { return "󱈸" }
                return "󰁹"
            }
        }

        Text {
            Layout.alignment: Qt.AlignHCenter

            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 10
            color: usedColor
            
            text: Math.floor(battery_percentage * 100)
        }

    }


    //BarBluetoothPopup { id: popup }
}
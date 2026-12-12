import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components
import qs.menu

Item {
    id: root

    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.margins: padding

    implicitHeight: layout.implicitHeight

    ColumnLayout {
        id: layout

        anchors.fill: parent
        spacing: padding

        RowLayout {
            Layout.fillWidth: true
            spacing: padding

            visible: true

            Rectangle {
                implicitWidth: labelTele.implicitWidth + (padding * 2)
                implicitHeight: labelTele.implicitHeight

                color: theme.colors.accent

                Text {
                    id: labelTele
                    anchors.centerIn: parent

                    font.family: theme.fontBlack; font.weight: 900; font.pointSize: 10
                    color: theme.colors.bg

                    text: "TELEMETRY"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true
                border.width: strokeWidth; border.color: theme.colors.accent
                color: theme.colors.bg
            }
        }
        
        //  TELEMETRY BARS

        //MenuTeleBar {
            //noBar: true

            //barName: "UPTIME"
            //valueName: uptime
            
        //}

        MenuTeleBar {
            enabled: !audio_volumeMuted

            barName: "VOL"
            valueName: audio_volumeMuted ? "MUTED" : audio_volume + "%"

            value: audio_volume
            valueMax: 100
        }

        MenuTeleBar {
            enabled: hasNetwork
            fill: true

            barName: "NET"
            valueName: "******"//network.name

            value: network.signalStrength || 0
            valueMax: 1
        }
        
        MenuTeleBar {
            barName: "RAM"
            valueName: (memoryTotal - memoryUsed).toFixed(1) + " GB"

            value: memoryUsed
            valueMax: memoryTotal
        }

        MenuTeleBar {
            barName: "DISK"
            valueName: diskLeft.toFixed(1) + " GB"

            value: (diskTotal - diskLeft)
            valueMax: diskTotal
        }
    }
}
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components
import qs.menu.widgets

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

            visible: false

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
                implicitHeight: layout.implicitHeight

                border.width: strokeWidth; border.color: theme.colors.accent
                color: theme.colors.bg
            }
        }
        
        
        MenuTeleBar {}
        MenuTeleBar {}

        MenuTeleBar {
            barName: "RAM"
            valueName: memoryFree + " GB"
            value: memoryFree
            valueMax: memoryTotal
        }
    }










}
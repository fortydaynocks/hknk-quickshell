
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

import Quickshell.Hyprland

Item {
    id: root

    implicitWidth: layoutColumn.width
    implicitHeight: layoutColumn.height

    Connections {
        id: colorCheck

        property var isMyAreaBright: false
        property var threshold: 0.6
        property var darkColor: isMyAreaBright ? theme.colors.accent2 : theme.colors.bg
        property var brightColor: isMyAreaBright ? theme.colors.bg : theme.colors.accent2
        
        target: wallpaperSampler;

        function onPaint() {
            isMyAreaBright = wallpaperSampler.getAreaBrightness(root) >= threshold
        }
    }

    //Timer {
        //interval: 1000
        //running: true
        //repeat: true

        //onTriggered: console.log(desktopPanel.decideItemBrightness(root)) //
   // }

    ColumnLayout {
        id: layoutColumn
        spacing: padding

        RowLayout {
            id: layoutRow
            Layout.alignment: Qt.AlignRight
            spacing: padding
            
            Text {
                id: labelH
                
                font.family: theme.font.family
                font.weight: 900
                font.pointSize: 40

                color: colorCheck.brightColor

                text: shellRoot.timeH
            }

            Item { implicitWidth: 10 }

            Text {
                id: labelM
                
                font.family: theme.font.family
                font.weight: 100
                font.pointSize: 40

                color: colorCheck.brightColor
                //opacity: 0.5

                text: shellRoot.timeM
            }
        }
        
        RowLayout {
            spacing: padding
            Layout.alignment: Qt.AlignRight

            //Rectangle {
                //Layout.fillWidth: true
                //implicitHeight: 2

                //color: theme.colors.accent
                //opacity: 0.5
            //}

            Text {
                font.family: theme.font.family
                font.weight: 900
                font.pointSize: 10

                color: colorCheck.darkColor

                text: Qt.formatDateTime(clock.date, "dddd").toUpperCase()

                Rectangle {
                    anchors.centerIn: parent

                    implicitWidth: parent.width + (padding * 2)
                    implicitHeight: parent.height

                    color: colorCheck.brightColor
                    z: -1
                }
            }

            Item {}

            Text {
                id: dayLabel

                font.family: theme.font.family
                font.weight: 400
                font.pointSize: 10

                color: colorCheck.brightColor

                text: Qt.formatDateTime(clock.date, "dd MMM yyyy").toUpperCase()
            }
        }

        Text { Layout.alignment: Qt.AlignRight; font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor; text: ". . . .\n. . . ." }
    }

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
        
    }
}
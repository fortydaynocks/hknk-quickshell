import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Item {
    id: root

    implicitWidth: barSize
    
    ColumnLayout {
        anchors.centerIn: parent
        spacing: padding
        
        Rectangle {
            implicitWidth: root.width - (strokeWidth * 2)
            implicitHeight: implicitWidth * 2

            color: theme.colors.bg

            Text {
                anchors.centerIn: parent

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent
                
                text: "⏻"
            }
        }

        Rectangle {
            implicitWidth: root.width - (strokeWidth * 2)
            implicitHeight: implicitWidth * 2

            color: theme.colors.bg

            Text {
                anchors.centerIn: parent

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent
                
                text: ""
            }
        }

        Rectangle {
            implicitWidth: root.width - (strokeWidth * 2)
            implicitHeight: implicitWidth * 2

            color: theme.colors.bg

            Text {
                anchors.centerIn: parent

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent
                
                text: ""
            }
        }

        Rectangle {
            implicitWidth: root.width - (strokeWidth * 2)
            implicitHeight: implicitWidth * 2

            color: theme.colors.bg

            Text {
                anchors.centerIn: parent

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                color: theme.colors.accent
                
                text: ""
            }
        }
    }
}
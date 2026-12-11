import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components

RowLayout {
    id: root

    Layout.fillWidth: true
    implicitHeight: 50
    
    spacing: padding

    //Item {
        //implicitWidth: root.height
        //implicitHeight: root.height

        //Text {
            //anchors.centerIn: parent
            //font.family: theme.font.family; font.weight: 900; font.pointSize: 60
            //color: theme.colors.accent

            //text: "󰦺"
        //}
    //}

    Item {
        implicitWidth: root.implicitHeight
        implicitHeight: root.implicitHeight

        Shape_4Star {
            anchors.left: parent.left
            anchors.top: parent.top

            implicitWidth: parent.implicitHeight / 2
            implicitHeight: parent.implicitHeight / 2

            color: theme.colors.accent
        }

        Shape_4Star {
            anchors.left: parent.left
            anchors.bottom: parent.bottom

            implicitWidth: parent.implicitHeight / 2
            implicitHeight: parent.implicitHeight / 2

            color: theme.colors.accent
        }

        Shape_4Star {
            anchors.right: parent.right
            anchors.top: parent.top

            implicitWidth: parent.implicitHeight / 2
            implicitHeight: parent.implicitHeight / 2

            color: theme.colors.accent
        }

        Shape_4Star {
            anchors.right: parent.right
            anchors.bottom: parent.bottom

            implicitWidth: parent.implicitHeight / 2
            implicitHeight: parent.implicitHeight / 2

            color: theme.colors.accent
        }
    }

    Rectangle {
        Layout.fillHeight: true
        implicitWidth: labelTime.implicitWidth + (padding * 2)

        border.width: strokeWidth; border.color: theme.colors.accent
        color: "transparent"

        Text {
            id: labelTime

            anchors.centerIn: parent

            font.family: theme.fontBlack; font.weight: 900; font.pointSize: 25
            color: theme.colors.white

            text: Qt.formatTime(clock.date, "  hh:mm  ")
        }
    }

    Rectangle {
        Layout.fillWidth: true
        Layout.fillHeight: true

        color: theme.colors.accent
        
        Item {
            id: item
            
            anchors.fill: parent
            //anchors.margins: padding

            RowLayout {
                anchors.fill: parent
                spacing: padding

                Item { implicitWidth: padding }
                                
                Shape_4Star { implicitWidth: root.height; implicitHeight: root.height / 2; color: theme.colors.bg }
                                
                Item { Layout.fillWidth: true }

                ColumnLayout {
                    Layout.alignment: Qt.AlignRight
                    spacing: 0

                    visible: true

                    Rectangle {
                        Layout.alignment: Qt.AlignRight

                        implicitWidth: labelDay.width + (padding * 2)
                        implicitHeight: labelDay.height

                        color: theme.colors.bg

                        Text {
                            id: labelDay

                            anchors.centerIn: parent

                            font.family: theme.fontBlack; font.weight: 600; font.pointSize: 10
                            color: theme.colors.white

                            text: Qt.formatDate(clock.date, "dddd").toUpperCase() 
                        }
                    }

                    Text {
                        Layout.alignment: Qt.AlignRight

                        font.family: theme.fontBlack; font.weight: 600; font.pointSize: 10
                        color: theme.colors.bg

                        text: Qt.formatDate(clock.date, "[ dd MMMM yyyy ]").toUpperCase()
                    }
                    
                }

                Item { implicitWidth: padding }
            }

            }

            //Text {
            //    anchors.top: parent.top
            //    anchors.left: parent.left

            //    font.family: theme.font.family; font.weight: 900; font.pointSize: 20
            //    color: theme.colors.bg

            //    text: "::"
            //}

            //Text {
            //    anchors.bottom: parent.bottom
            //    anchors.right: parent.right

            //    font.family: theme.font.family; font.weight: 900; font.pointSize: 20
            //    color: theme.colors.bg

            //    text: "◢"
            //}

            

        
    }

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
        
    }
}
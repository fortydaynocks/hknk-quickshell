import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components

Item {
    id: root

    Layout.fillWidth: true
    implicitHeight: 50

    RowLayout {
        anchors.fill: parent
        spacing: padding

        Item { implicitWidth: parent.height / 2 }

        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true

            color: mediaColor

            

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                x: -(width / 2)

                implicitWidth: parent.height + (padding * 4)
                implicitHeight: width
                radius: width / 2

                color: theme.colors.bg
            }

            Shape_4StarInv {
                anchors.verticalCenter: parent.verticalCenter
                x: -(width / 2)

                implicitWidth: parent.height
                implicitHeight: parent.height

                color: mediaColor
            }

            Item {
                anchors.fill: parent
                anchors.margins: padding

                Rectangle {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter

                    implicitHeight: parent.height
                    implicitWidth: labelTitle.implicitWidth + (padding * 4)
                    color: theme.colors.bg

                    Shape_4Star {
                        x: -((parent.width / 4) + (width * 2))
                        anchors.verticalCenter: parent.verticalCenter

                        implicitWidth: parent.height
                        implicitHeight: parent.height

                        color: theme.colors.bg
                    }

                    Shape_4Star {
                        x: -((parent.width / 4) + (width))
                        anchors.verticalCenter: parent.verticalCenter

                        implicitWidth: parent.height
                        implicitHeight: parent.height

                        color: theme.colors.bg
                    }

                    Shape_4Star {
                        x: -(parent.width / 4)
                        anchors.verticalCenter: parent.verticalCenter

                        implicitWidth: parent.height
                        implicitHeight: parent.height

                        color: theme.colors.bg
                    }

                    Text {
                        id: labelTitle

                        anchors.centerIn: parent

                        wrapMode: Text.WordWrap
                        font.family: theme.fontBlack; font.weight: 900; font.pointSize: 15
                        color: theme.colors.white

                        text: "MEDIA"
                    }
                }
            }
        }
    }
}
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components

Item {
    id: root

    Layout.fillWidth: true
    implicitHeight: layout.implicitHeight

    ColumnLayout {
        id: layout

        anchors.fill: parent
        spacing: padding

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter

            wrapMode: Text.WordWrap
            font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
            
            color: theme.colors.white

            text: media_artist
        }

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter

            wrapMode: Text.WordWrap
            font.family: theme.fontBlack; font.weight: 900; font.pointSize: 15
            color: mediaColor

            text: media_title
        }

        Item { implicitHeight: padding }
        Rectangle { Layout.alignment: Qt.AlignHCenter; implicitWidth: parent.width * 0.75; implicitHeight: strokeWidth; color: theme.colors.grey }
        Item { implicitHeight: padding }

        RowLayout {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter

            implicitHeight: 50
            spacing: padding

            Item { Layout.fillWidth: true }

            Repeater {
                //  [ inactiveIcon, activeIcon, active?, clickFunction ]

                model: [
                    ["󰓛", "󰓛", false, function() { media.stop() }],
                    ["󰒮", "󰒮", false, function() { media.previous() }],
                    ["󰄽", "󰄽", false, function() { media.seek(-5) }],
                    ["󰐊", "󰏤", media && media.isPlaying, function() { media.isPlaying = !media.isPlaying }],
                    ["󰄾", "󰄾", false, function() { media.seek(5) }],
                    ["󰒭", "󰒭", false, function() { media.next() }],
                ]

                Rectangle {
                    id: controlButton

                    property bool hovering: false
                    property bool active: modelData[2]

                    Layout.fillWidth: true
                    implicitHeight: parent.height

                    color: hovering ? theme.colors.grey : (active ? mediaColor : "transparent")

                    Text {
                        anchors.centerIn: parent

                        font.family: theme.font.family; font.weight: 900; font.pointSize: 25
                        color: active ? theme.colors.bg : theme.colors.white

                        text: active ? modelData[1] : modelData[0]
                    }

                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true
                        acceptedButtons: Qt.LeftButton

                        onClicked: function(mouse) {
                            if (media && media.canControl && modelData[3]) {
                                modelData[3]()
                            }
                        }

                        onEntered: hovering = true
                        onExited: hovering = false

                    }
                }
            }

            Item { Layout.fillWidth: true }
        }

        

        Item { implicitHeight: padding }
        Rectangle { Layout.alignment: Qt.AlignHCenter; implicitWidth: parent.width * 0.75; implicitHeight: strokeWidth; color: theme.colors.grey }
        Item { implicitHeight: padding }
    }
}
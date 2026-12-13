import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components

Rectangle {
    id: root

    property real rotationSpeed: 0.25

    Layout.fillWidth: true
    implicitHeight: 300

    color: mediaColor

    ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: padding

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter

            elide: Text.ElideRight; maximumLineCount: 1
            font.family: theme.fontBlack; font.weight: 900; font.pointSize: 15
            color: theme.colors.black

            text: media.identity || "Unknown Player"
        }

        Text {
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter

            elide: Text.ElideRight; maximumLineCount: 1
            font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
            color: theme.colors.black

            text: "ID " + (media.uniqueId || "??") + "  "
        }
    }

    Item {
        anchors.bottom: parent.bottom
        anchors.horizontalCenter: parent.horizontalCenter

        Rectangle {
            anchors.centerIn: parent

            implicitWidth: root.width
            implicitHeight: width
            radius: width / 2

            color: mediaColor

            Rectangle {
                anchors.centerIn: parent

                implicitWidth: parent.width - (padding * 2)
                implicitHeight: width
                radius: width / 2

                color: theme.colors.bg

                Image {
                    anchors.centerIn: parent
                    
                    sourceSize.width: parent.width * 0.95
                    rotation: 45

                    source: Quickshell.shellPath("images/vinylBlur2.png")
                    opacity: 0.05
                }

                Rectangle {
                    anchors.centerIn: parent

                    implicitWidth: parent.width * 0.95
                    implicitHeight: width
                    radius: width / 2

                    border.width: strokeWidth * 2; border.color: mediaColor
                    color: "transparent"
                    opacity: 0.1
                }

                Rectangle {
                    anchors.centerIn: parent

                    implicitWidth: parent.width * 0.45
                    implicitHeight: width
                    radius: width / 2

                    color: theme.colors.bg
                }

                Rectangle {
                    id: vinylImage

                    anchors.centerIn: parent

                    implicitWidth: parent.width * 0.4
                    implicitHeight: width
                    radius: width / 2

                    border.width: strokeWidth * 2; border.color: mediaColor
                    color: theme.colors.bg
                    opacity: media && media.isPlaying ? 1 : 0.25

                    ClippingWrapperRectangle {
                        anchors.centerIn: parent
                        implicitWidth: parent.width - (padding * 2)
                        implicitHeight: width
                        radius: width

                        Image {
                            anchors.centerIn: parent
                            
                            sourceSize.width: parent.width
                            source: media_art
                        }
                    }

                    Rectangle {
                        anchors.centerIn: parent

                        implicitWidth: parent.width - (padding * 2)
                        implicitHeight: width
                        radius: width / 2

                        border.width: strokeWidth * 4; border.color: theme.colors.bg
                        color: "transparent"
                    }

                    Behavior on opacity { NumberAnimation { duration: 100; easing.type: Easing.OutCirc }}
                }

                Item {
                    id: vinylText

                    anchors.centerIn: parent
                    implicitWidth: parent.width * 0.9
                    implicitHeight: width

                    opacity: media && media.isPlaying ? 1 : 0.25

                    Item {
                        anchors.left: parent.left
                        anchors.verticalCenter: parent.verticalCenter

                        implicitWidth: parent.width * 0.25
                        implicitHeight: labelArtist.implicitHeight

                        Text {
                            id: labelArtist

                            anchors.fill: parent

                            elide: Text.ElideRight; maximumLineCount: 10; wrapMode: Text.WrapAnywhere
                            font.family: theme.fontBlack; font.weight: 400; font.pointSize: 8
                            color: theme.colors.white

                            text: media_artist
                        }
                    }

                    Item {
                        anchors.right: parent.right
                        anchors.verticalCenter: parent.verticalCenter

                        implicitWidth: parent.width * 0.25
                        implicitHeight: labelTitleDisc.implicitHeight

                        Text {
                            id: labelTitleDisc

                            anchors.fill: parent
                            horizontalAlignment: Text.AlignLeft
                            rotation: 180

                            elide: Text.ElideRight; maximumLineCount: 10; wrapMode: Text.WrapAnywhere
                            font.family: theme.fontBlack; font.weight: 400; font.pointSize: 8
                            color: theme.colors.white

                            text: media_title
                        }
                    }

                    Behavior on opacity { NumberAnimation { duration: 100; easing.type: Easing.OutCirc }}
                }

                Rectangle {
                    anchors.centerIn: parent

                    implicitWidth: parent.width / 25
                    implicitHeight: width
                    radius: width / 2

                    color: theme.colors.bg
                    
                    Rectangle {
                        anchors.centerIn: parent

                        implicitWidth: parent.width * 0.25
                        implicitHeight: width
                        radius: width / 2

                        color: mediaColor
                    }
                }
            }
        }
    }

    FrameAnimation {
        running: media && media.isPlaying == true
        onTriggered: if (media) {
            vinylImage.rotation += rotationSpeed
            vinylText.rotation += rotationSpeed
        }

    }
}
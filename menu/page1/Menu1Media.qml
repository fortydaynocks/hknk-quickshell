import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import Quickshell.Services.Mpris

import qs.components
import qs.menu.page1

Rectangle {
    id: root

    property var mediaPos: media.position || 1
    property var mediaLength: media.length || 1

    property var mediaPosFormat: Math.floor(mediaPos / 60) + ":" + Math.floor(mediaPos % 60).toString().padStart(2, "0") || "0:00"
    property var mediaLengthFormat: Math.floor(mediaLength / 60) + ":" + Math.floor(mediaLength % 60).toString().padStart(2, "0") || "0:00"

    Layout.fillWidth: true
    implicitHeight: 110

    border.width: strokeWidth; border.color: mediaColor
    color: theme.colors.bg

    ColumnLayout {
        id: layout

        anchors.fill: parent
        anchors.margins: padding * 2

        spacing: padding

        RowLayout {
            spacing: padding

            Item {
                implicitWidth: labelTitle.implicitHeight + (padding  * 2)
                implicitHeight: labelTitle.height

                Text {
                    id: labelTitle

                    //horizontalAlignment: Text.AlignRight

                    anchors.centerIn: parent
                    rotation: -90

                    font.family: theme.fontBlack; font.weight: 800; font.pointSize: 10
                    color: theme.colors.white

                    text: "MEDIA"
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.fillHeight: true

                color: mediaColor

                Item {
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.margins: padding

                    x: layoutButtons.implicitWidth + (padding * 4)
                    implicitWidth: parent.width * 0.4

                    Menu1Cava { opacity: 0.15; visible: media.isPlaying }
                }

                RowLayout {
                    anchors.fill: parent
                    anchors.margins: padding
                    spacing: padding

                    visible: true

                    ColumnLayout {
                        id: layoutButtons

                        spacing: padding

                        Rectangle {
                            implicitWidth: 25
                            implicitHeight: 25

                            color: theme.colors.bg

                            Text {
                                anchors.centerIn: parent

                                font.family: theme.font.family; font.weight: 900; font.pointSize: 15
                                color: media_playing ? theme.colors.white : mediaColor

                                text: "󰒭"
                            }
                        }

                        Rectangle {
                            implicitWidth: 25
                            implicitHeight: 25

                            color: theme.colors.bg

                            Text {
                                anchors.centerIn: parent

                                font.family: theme.font.family; font.weight: 900; font.pointSize: 15
                                color: media_playing ? theme.colors.white : mediaColor

                                text: media_playing ? "󰏤" : "󰐊"
                            }
                        }
                    }

                    ColumnLayout {
                        id: layoutNames
                        spacing: 0

                        Text {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignRight

                            elide: Text.ElideRight; maximumLineCount: 1
                            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 12
                            style: Text.Outline; styleColor: theme.colors.bg
                            color: mediaColor

                            text: media_artist
                        }

                        Text {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignRight
                            
                            elide: Text.ElideRight; maximumLineCount: 2; wrapMode: Text.WordWrap
                            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 12
                            color: theme.colors.bg

                            text: media_title
                        }
                    }
                }
            }

            Rectangle { 
                implicitWidth: parent.height
                implicitHeight: parent.height
                
                color: theme.colors.bg

                Shape_Focus { anchors.fill: parent; color: theme.colors.white; z: 2 }

                Image {
                    anchors.fill: parent
                    anchors.margins: 0

                    source: media_art || media_artPlaceholder
                    
                }
            }
        }

        RowLayout {
            spacing: padding * 2

            Text {
                maximumLineCount: 1
                font.family: theme.fontBlack; font.weight: 100; font.pointSize: 8
                color: theme.colors.white

                text: mediaPosFormat
            }

            Text {
                maximumLineCount: 1
                font.family: theme.fontBlack; font.weight: 100; font.pointSize: 8
                color: mediaColor

                text: "[ STOPPED ]"

                visible: !media.isPlaying
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignHCenter

                implicitHeight: strokeWidth

                color: Qt.darker(mediaColor, 4)

                Rectangle {
                    anchors.left: parent.left

                    implicitWidth: parent.width * (mediaPos / mediaLength)
                    implicitHeight: parent.height

                    color: mediaColor
                }
            }

            Text {
                maximumLineCount: 1
                font.family: theme.fontBlack; font.weight: 100; font.pointSize: 8
                color: theme.colors.white

                text: mediaLengthFormat
            }
        }
    }

    FrameAnimation {
        running: true
        onTriggered: if (media) { mediaPosChanged() }

    }
}
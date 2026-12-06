import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import Quickshell.Services.Mpris

Rectangle {
    id: root

    property var media: Mpris.players.values[Mpris.players.values.length - 1] || null
    property var mediaArtist: media ? media.trackArtist : "?"
    property var mediaTitle: media ? media.trackTitle : ""
    property var mediaPlaying: media ? media.isPlaying : false

    property var mainColor: Qt.lighter(getMediaColorsAdj()[1], 1.5) || theme.colors.accent

    Layout.fillWidth: true
    implicitHeight: 200

    color: theme.colors.bg

    border.color: mainColor
    border.width: strokeWidth

    Item {
        anchors.fill: parent
        anchors.margins: padding + (strokeWidth * 2)
        clip: true
    
        Text {
            anchors.fill: parent

            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 17.5
            color: mainColor
            
            horizontalAlignment: Text.AlignRight
            maximumLineCount: 4
            wrapMode: Text.WrapAnywhere
            elide: Text.ElideRight

            text: mediaTitle.toUpperCase()
        }

        RowLayout {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            
            Text {
                Layout.alignment: Qt.AlignLeft
                Layout.fillWidth: true

                font.family: theme.font.family; font.weight: 900; font.pointSize: 10

                maximumLineCount: 3
                wrapMode: Text.WrapAnywhere
                elide: Text.ElideLeft

                color: mainColor
                opacity: 0.5

                text: mediaArtist.toUpperCase()
                
                //visible: false
            }

            Rectangle {
                Layout.alignment: Qt.AlignBottom

                implicitWidth: root.width * 0.125
                implicitHeight: root.width * 0.125

                color: theme.colors.bg

                Text {
                    anchors.centerIn: parent

                    font.family: theme.font.family; font.weight: 900; font.pointSize: 25
                    color: mainColor

                    text: "󰐊"
                }
            }

            Rectangle {
                Layout.alignment: Qt.AlignBottom

                implicitWidth: root.width * 0.125
                implicitHeight: root.width * 0.125

                color: theme.colors.bg

                Text {
                    anchors.centerIn: parent

                    font.family: theme.font.family; font.weight: 900; font.pointSize: 25
                    color: mainColor

                    text: "󰒭"
                }
            }

        }
    } 

    ColorQuantizer {
        id: colorQ
        source: mediaArt || mediaArtPlaceholder

        depth: 1
        rescaleSize: 32
    }

    function getMediaColors() {
        return colorQ.colors
    }

    function getMediaColorsAdj() {
        let colors = getMediaColors()
        let newColors = []
        let minValue = 0.5

        for (let color of colors) {
            let newColor = Qt.hsva(color.hsvHue, color.hsvSaturation, Math.max(color.hsvValue, minValue), color.a)
            newColors.push(newColor)
        }

        return newColors
    }
}

import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

Text {
    id: root

    font.family: theme.font.family
    font.weight: 400
    font.pointSize: 150

    color: "transparent"
    style: Text.Outline
    styleColor: colorCheck.brightColor

    opacity: 0.15

    text: "HKNK"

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
}
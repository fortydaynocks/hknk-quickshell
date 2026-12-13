import Quickshell
import Quickshell.Io
import QtQuick

import Quickshell.Widgets
import QtQuick.Layouts

import Quickshell.Services.Mpris

Item {
    id: root

    property int barCount: 20
    property int barSize: 5
    property var barLevels: {
        let initialLevels = [];

        //  makes [barCount] number of levels inside barLevels, each at 0.0
        for (let i = 0; i < barCount; i++) {
            initialLevels.push(0.0);

        }
        return initialLevels;
    }

    property real glowThreshold: 0.8
    property real darkThreshold: 0.2

    property string cavaConfig: [

        "[general]",
        "autosens = 1",
        "sensitivity = 100",
        "bars = " + barCount,
        "framerate = 60",

        "ower_cutoff_freq = 50",
        "igher_cutoff_freq = 20000",

        "[output]",
        "method = raw",
        "raw_target = /dev/stdout",
        "data_format = ascii",
        "ascii_max_range = 1000",
        "bar_delimiter = 59",   //  A SEMICOLON

        "channels = mono",

        "[smoothing]",
        "monstercat = 1",
        "waves = 0",
        "noise_reduction = 5",
    ].join("\\n")

    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.alignment: Qt.AlignHCenter

    clip: true

    Item {
        anchors.fill: parent
        visible: media && media.isPlaying

        RowLayout {
            id: layout
            anchors.fill: parent
            spacing: 1

            Repeater {
                model: barLevels

                Rectangle {
                    Layout.alignment: Qt.AlignBottom | Qt.AlignHCenter

                    implicitWidth: barSize
                    implicitHeight: parent.height

                    color: "transparent"

                    Rectangle {
                        anchors.bottom: parent.bottom

                        property real sizePercent: height / parent.height

                        implicitWidth: parent.width
                        implicitHeight: parent.height * modelData

                        color: sizePercent >= glowThreshold ? Qt.lighter(mediaColor, 2): (sizePercent > darkThreshold ? mediaColor : Qt.darker(mediaColor, 2) )
                    }
                }
            }
        }
    }

    Process {
        id: cavaProcess
        running: true

        command: ["bash", "-c", "cava -p <(printf '" + root.cavaConfig + "\\n')"]

        stdout: SplitParser {
            onRead: data => {
                let cleanData = data.trim() //  REMOVES EMPTY CHARACTERS
                if (cleanData.length == 0) return;

                let tokens = cleanData.split(";")   //  REMEMBER "bar_delimiter = 59"?
                let availableTokens = Math.min(tokens.length, root.barCount)    //  IN CASE WE GET TOO MANY BARS
                let nextLevels = []

                for (let i = 0; i < root.barCount; i++) {
                    let rawAmp = i < availableTokens ? (parseInt(tokens[i]) || 0) : 0;  //  GUARD AGAINST WEIRD STUFF, SET IT TO 0 IF WEIRD STUFF HAPPENS
                    let normalizedLevel = Math.max(0.0, Math.min(1.0, rawAmp / 1000.00));    //  AMPLITUDE SET TO A VALUE BETWEEN 0 AND 1 - NORMALIZATIOn
                    nextLevels.push(normalizedLevel);

                }

                root.barLevels = nextLevels;
            }
        }
    }

}
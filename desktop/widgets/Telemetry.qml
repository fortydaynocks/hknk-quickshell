
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts

import Quickshell.Hyprland
import Quickshell.Services.Pipewire

ColumnLayout {
    id: root
    spacing: padding

    Connections {
        id: colorCheck

        property var isMyAreaBright: false
        property var threshold: 0.6
        property var darkColor: isMyAreaBright ? theme.colors.accent2 : theme.colors.bg
        property var brightColor: isMyAreaBright ? theme.colors.bg : theme.colors.accent2
        property var brightColor2: isMyAreaBright ? theme.colors.dark2 : theme.colors.accent2
        
        target: wallpaperSampler;

        function onPaint() {
            isMyAreaBright = wallpaperSampler.getAreaBrightness(root) >= threshold
        }
    }

    Text {
        font.family: theme.font.family
        font.weight: 100
        font.pointSize: 20

        color: colorCheck.brightColor

        text: "󰦺 INFO"
    }

    RowLayout {
        Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor; text: "◤◤◤◤" }
        Item { Layout.fillWidth: true }
        Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: colorCheck.brightColor; text: "" }
    }

    RowLayout {
        spacing: padding

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.brightColor

            text: "UPTIME"
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor

            text: processUptime.value

            Process {
                id: processUptime

                property var value: ""

                command: ["bash", "-c", "uptime | awk ' {print $1}'"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processUptime.value = Qt.formatTime(text.trim(), "hh'h' mm'm' ss's'").toUpperCase() //text.trim()
                }

                
            }

            Timer { interval: 1000; running: true; repeat: true; onTriggered: { processUptime.running = true } }
        }
    }

    RowLayout {
        spacing: padding

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.brightColor

            text: "RAM"
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor

            text: processRamUsed.value

            Process {
                id: processRamUsed

                property var value: ""

                command: ["bash", "-c", "free -h --si | awk '/^Mem:/ {print $7}'"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processRamUsed.value = text.trim()
                }
            }

            Timer { interval: 500; running: true; repeat: true; onTriggered: { processRamUsed.running = true } }
        }

        Text {
            font.family: theme.font.family
            font.weight: 100
            font.pointSize: 10

            color: colorCheck.brightColor
            opacity: 0.5

            text: "| " + processRamTotal.value

            Process {
                id: processRamTotal

                property var value: ""

                command: ["bash", "-c", "free -h --si | awk '/^Mem:/ {print $2}'"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processRamTotal.value = text.trim()
                }
            }

            Timer { interval: 500; running: true; repeat: true; onTriggered: { processRamTotal.running = true } }
        }
    }

    RowLayout {
        spacing: padding

        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.brightColor

            text: "DISK"
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor

            text: processDiskUsed.value

            Process {
                id: processDiskUsed

                property var value: ""

                command: ["bash", "-c", "df -h | awk 'NR==2 {print $4}'"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processDiskUsed.value = text.trim()
                }
            }

            Timer { interval: 500; running: true; repeat: true; onTriggered: { processDiskUsed.running = true } }
        }

        Text {
            font.family: theme.font.family
            font.weight: 100
            font.pointSize: 10

            color: colorCheck.brightColor
            opacity: 0.5

            text: "| " + processDiskTotal.value

            Process {
                id: processDiskTotal

                property var value: ""

                command: ["bash", "-c", "df -h | awk 'NR==2 {print $2}'"]
                running: true

                stdout: StdioCollector {
                    onStreamFinished: processDiskTotal.value = text.trim()
                }
            }

            Timer { interval: 500; running: true; repeat: true; onTriggered: { processDiskTotal.running = true } }
        }
    }

    RowLayout {
        spacing: padding
        Text {
            font.family: theme.font.family
            font.weight: 900
            font.pointSize: 10

            color: colorCheck.brightColor

            text: "VOLUME"
        }

        Item {}

        Text {
            font.family: theme.font.family
            font.weight: 400
            font.pointSize: 10

            color: colorCheck.brightColor

            text: Math.round(Pipewire.defaultAudioSink.audio.volume * 100) + "%"
        }
    }
}
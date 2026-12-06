import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import QtQuick.Shapes

import Quickshell.Services.Pipewire


Item {
    id: root

    property bool hovering: false

    property bool volumeMuted: Pipewire.defaultAudioSink.audio.muted
    property int volumeValue: Math.round(Pipewire.defaultAudioSink.audio.volume * 100)
    
    property real memoryFree: 1
    property real memoryTotal: 1

    implicitWidth: barSize
    implicitHeight: layout.height

    RowLayout {
        id: layout
        anchors.centerIn: parent
        spacing: padding

        //implicitWidth: barSidebar.implicitWidth
        //implicitHeight: layout.implicitHeight + (padding * 2)

        
        Rectangle {
            implicitHeight: 60
            implicitWidth: barSize * 0.2

            color: theme.colors.dark2
            opacity: volumeMuted ? 0.2 : 1

            Rectangle {
                anchors.bottom: parent.bottom
                implicitWidth: parent.width
                implicitHeight: volumeMuted ? 0 : parent.height * (volumeValue / 100)

                color: theme.colors.accent

                Behavior on implicitHeight { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
            }

            Behavior on opacity { NumberAnimation { duration: 400; easing.type: Easing.OutCirc } }
        }

        Rectangle {
            implicitHeight: 60
            implicitWidth: barSize * 0.2

            color: theme.colors.dark2

            Rectangle {
                anchors.bottom: parent.bottom
                implicitWidth: parent.width
                implicitHeight: parent.height * ((memoryTotal - memoryFree) / memoryTotal)

                color: theme.colors.accent

                Behavior on implicitHeight { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
            }
        }

        Rectangle {
            implicitWidth: barSidebar.implicitWidth
            implicitHeight: barSidebar.implicitWidth

            visible: false

            Path {
                startX: 100; startY: 0

                PathArc {
                    x: 0; y: 100
                    radiusX: 100; radiusY: 100
                    useLargeArc: true
                }
            }

            Shape {
                id: shape
                anchors.centerIn: parent

                implicitWidth: parent.width
                implicitHeight: parent.height

                layer.enabled: true
                layer.samples: 4

                ShapePath {
                    id: path
                    
                    strokeWidth: shellRoot.strokeWidth * 3
                    fillColor: "transparent"

                    PathAngleArc {
                        centerX: shape.width * 0.5
                        centerY: shape.height * 0.5

                        radiusX: (shape.width - path.strokeWidth) * 0.4
                        radiusY: (shape.width - path.strokeWidth) * 0.4
                        
                        startAngle: -90
                        sweepAngle: 180

                    }
                }
                
            }
        }

        
    }

    BarGaugesPopup {}

    Process {
        id: processMemoryFree

        command: ["bash", "-c", "free -h --si | awk '/^Mem:/ {print $7}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: root.memoryFree = text.trim().replace("G", "")
        }
    }

    Process {
        id: processMemoryTotal

        command: ["bash", "-c", "free -h --si | awk '/^Mem:/ {print $2}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: root.memoryTotal = text.trim().replace("G", "")
        }
    }

    Timer { interval: 500; running: true; repeat: true; onTriggered: { processMemoryFree.running = true; processMemoryTotal.running = true } }

    PwObjectTracker {
        objects: [Pipewire.defaultAudioSink]
    }
}
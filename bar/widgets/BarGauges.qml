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

        PopupWindow {
            id: popup

            anchor.window: panel

            implicitWidth: popupLayout.implicitWidth + (padding * 2)
            implicitHeight: root.height
            //visible: root.hovering
            visible: true

            color: "transparent"

            Rectangle {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter

                implicitWidth: parent.width
                implicitHeight: parent.width
                
                color: theme.colors.accent
                clip: true
                
                RowLayout {
                    id: popupLayout

                    anchors.verticalCenter: parent.verticalCenter
                    spacing: padding
                    clip: true

                    Rectangle {
                        
                        implicitHeight: popup.height - (strokeWidth * 2)
                        implicitWidth: popupTitle.width + (padding * 4)

                        color: theme.colors.bg

                        Text {
                            id: popupTitle

                            anchors.centerIn: parent
                            font.family: theme.fontBlack; font.weight: 800; font.pointSize: 10

                            color: theme.colors.accent
                            
                            text: "TELEMETRY"

                            Component.onCompleted: {
                                console.log(font.family)
                            }
                        }
                    }

                    Item { implicitWidth: padding }

                    ColumnLayout {
                        spacing: padding
                        Layout.alignment: Qt.AlignVCenter

                        RowLayout {
                            Rectangle {
                                implicitWidth: volumeMuted ? parent.height : 0
                                implicitHeight: parent.height

                                color: theme.colors.bg
                                visible: volumeMuted

                                Text {
                                    anchors.centerIn: parent
                                    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                                    color: theme.colors.accent

                                    text: "󱎘"
                                }

                                Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                            }

                            Text {
                                font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                                color: theme.colors.bg

                                text: volumeMuted ? "AUDIO MUTED" : "VOLUME | " + volumeValue + "%"
                            } 
                        }
                              
                        Text {
                            font.family: theme.font.family; font.weight: 900; font.pointSize: 10
                            color: theme.colors.bg

                            text: "RAM | " + root.memoryFree + " GB LEFT"
                        }   
                    }

                    Item { implicitWidth: padding * 8 }

                    ColumnLayout {
                        spacing: padding

                        Rectangle {
                            implicitWidth: 120
                            implicitHeight: popup.height * 0.125

                            color: theme.colors.bg
                            opacity: volumeMuted ? 0.2 : 1

                            Rectangle {
                                anchors.left: parent.left
                                implicitWidth: volumeMuted ? 0 : parent.width * (volumeValue / 100)
                                implicitHeight: parent.height

                                color: theme.colors.accent2

                                Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                            }

                            Behavior on opacity { NumberAnimation { duration: 400; easing.type: Easing.OutCirc } }
                        }

                        Item { implicitHeight: popup.height * 0.125 }

                        Rectangle {
                            implicitWidth: 120
                            implicitHeight: popup.height * 0.125

                            color: theme.colors.bg

                            Rectangle {
                                anchors.left: parent.left
                                implicitWidth: parent.width * ((memoryTotal - memoryFree) / memoryTotal)
                                implicitHeight: parent.height

                                color: theme.colors.accent2

                                Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                            }
                        }
                    }
                }
            }

            anchor.onAnchoring: {
                anchor.rect.x = panel.itemPosition(root).x + root.width
                anchor.rect.y = panel.itemPosition(root).y
            }
        }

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
}
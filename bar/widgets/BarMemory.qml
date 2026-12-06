import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import QtQuick.Shapes

import Quickshell.Services.Pipewire

RowLayout {
    id: root

    property int volumeValue: Math.round(Pipewire.defaultAudioSink.audio.volume * 100)
    property bool volumeMuted: Pipewire.defaultAudioSink.audio.muted
    
    Layout.alignment: Qt.AlignHCenter
    spacing: padding

    //implicitWidth: barSidebar.implicitWidth
    //implicitHeight: layout.implicitHeight + (padding * 2)

    
    Rectangle {
        implicitHeight: 60
        implicitWidth: barSize * 0.2

        color: theme.colors.dark2

        Rectangle {
            anchors.bottom: parent.bottom
            implicitWidth: parent.width
            implicitHeight: parent.height * (volumeValue)

            Component.onCompleted: { console.log(volumeValue) }

            color: theme.colors.accent
        }
    }

    Rectangle {
        implicitHeight: 60
        implicitWidth: barSize * 0.2

        color: theme.colors.dark2

        Rectangle {
            anchors.bottom: parent.bottom
            implicitWidth: parent.width
            implicitHeight: parent.height * 0.5

            color: theme.colors.accent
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



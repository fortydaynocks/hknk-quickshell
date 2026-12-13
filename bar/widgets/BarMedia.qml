
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell.Widgets

import qs.components

Item {
    id: root

    property bool hovering: false

    property int maxLength: 120
    property int scrollFactor: 60
    property int pauseFactor: 2000
    property bool exceedsLength: labelTitle.width + (padding * 4) > maxLength

    Layout.fillWidth: true
    implicitHeight: layout.implicitHeight + (padding * 2)

    visible: media

    Rectangle {
        anchors.fill: parent
        anchors.margins: padding

        color: hovering ? theme.colors.white : (media.isPlaying ? mediaColor : theme.colors.grey)

        ColumnLayout {
            id: layout

            anchors.fill: parent
            spacing: 0


            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 40

                color: theme.colors.bg

                BarMediaCava { visible: media.isPlaying }

                Text {
                    anchors.bottom: parent.bottom
                    anchors.horizontalCenter: parent.horizontalCenter

                    font.family: theme.font.family; font.weight: 400; font.pointSize: 15
                    color: hovering ? theme.colors.white : mediaColor

                    text: "󰏤"
                    visible: !media.isPlaying
                }
            }
            
            Rectangle { Layout.fillWidth: true; implicitHeight: padding; color: theme.colors.bg }
            Rectangle { Layout.fillWidth: true; implicitHeight: padding; color: hovering ? theme.colors.white : (media.isPlaying ? mediaColor : theme.colors.grey) }
            Item {
                id: labelTitlePlacer

                Layout.fillWidth: true
                implicitHeight: Math.min(labelTitle.width, maxLength)
                anchors.margins: padding
                
                clip: true

                Item {
                    id: labelTitleContainer

                    Layout.alignment: Qt.AlignHCenter
                    anchors.horizontalCenter: parent.horizontalCenter
                    
                    implicitWidth: parent.width
                    implicitHeight: labelTitle.width

                    Text {
                        id: labelTitle

                        anchors.centerIn: parent
                        rotation: -90

                        font.family: theme.fontBlack; font.weight: 400; font.pointSize: 8
                        color: hovering ? mediaColor : (media.isPlaying ? theme.colors.black : mediaColor)

                        text: media_title
                    }

                    SequentialAnimation {
                        id: animScroll
                        loops: Animation.Infinite

                        NumberAnimation { target: labelTitleContainer; property: "y"; from: 0; to: -(labelTitleContainer.height - labelTitlePlacer.height); duration: labelTitle.text.length * scrollFactor; easing.type: Easing.Linear }
                        PauseAnimation { duration: pauseFactor }
                        NumberAnimation { target: labelTitleContainer; property: "y"; from: -(labelTitleContainer.height - labelTitlePlacer.height); to: padding; duration: labelTitle.text.length * scrollFactor; easing.type: Easing.Linear }
                        PauseAnimation { duration: pauseFactor }
                    }
                }
            }
            Rectangle { Layout.fillWidth: true; implicitHeight: padding; color: hovering ? theme.colors.white : (media.isPlaying ? mediaColor : theme.colors.grey) }
            Rectangle { Layout.fillWidth: true; implicitHeight: padding; color: theme.colors.bg }

            Image {
                Layout.alignment: Qt.AlignHCenter
                
                sourceSize.width: parent.width
                sourceSize.height: parent.width

                source: media_art || media_artPlaceholder
                visible: media_art
                
                Shape_Focus { anchors.fill: parent; color: hovering ? theme.colors.white : mediaColor; borderLength: strokeWidth; borderWidth: strokeWidth }
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

        onClicked: function(mouse) {
            if (media && media.canControl) {
                if (mouse.button == Qt.LeftButton) { media.isPlaying = !media.isPlaying }
                else if (mouse.button == Qt.RightButton) { media.next() }
                else if (mouse.button == Qt.MiddleButton) { media.stop() }
            }
        }

        onEntered: hovering = true
        onExited: hovering = false

    }

    onExceedsLengthChanged: {
        labelTitleContainer.y = 0
        animScroll.stop()

        if (exceedsLength) {
            animScroll.restart()

        }
    }
}
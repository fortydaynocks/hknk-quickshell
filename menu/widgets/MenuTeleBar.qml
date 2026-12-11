import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components
import qs.menu.widgets

Item {
    id: root

    property bool enabled: true

    property var barName: "ABC"
    property var valueName: "DEF"
    property var barSegments: 20

    property real value: 0
    property real valueMax: 2
    property real valuePercent: value / valueMax

    implicitWidth: parent.width
    implicitHeight: 20

    RowLayout {
        id: layout
        spacing: padding

        anchors.fill: parent

        Item {}

        Item {
            implicitWidth: root.width / 6
            implicitHeight: root.height

            Text {
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter

                font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
                color: theme.colors.white

                text: root.barName
            }

            
        }

        Item {
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignVCenter

            implicitHeight: root.height / 2

            RowLayout {
                anchors.fill: parent
                spacing: padding

                Repeater {
                    model: barSegments

                    Rectangle {
                        property int index: modelData
                        property real indexPercent: Math.min(Math.max(0, index / barSegments), 1)
                        property real segmentDist: (1 / barSegments)
                        property real distanceFromValue: Math.abs(indexPercent - valuePercent).toFixed(2)
                        property real greaterThanValue: Math.round(distanceFromValue < segmentDist)

                        Layout.fillHeight: true
                        Layout.fillWidth: true

                        color: root.enabled ? (indexPercent <= valuePercent ? (greaterThanValue ? (value > segmentDist ? theme.colors.white : theme.colors.accent) : theme.colors.accent) : theme.colors.grey) : theme.colors.grey
                    
                    }
                }
            }
        }

        Item {
            implicitWidth: root.width / 6
            implicitHeight: root.height

            Text {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter

                font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
                color: theme.colors.white

                text: root.valueName
            }
        }

        Item {}
    }
}

import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components
import qs.menu.page1

Item {
    id: root

    property int thisPage: 1

    anchors.centerIn: parent

    implicitWidth: parent.width
    implicitHeight: parent.height

    visible: menuRoot.menuPage == thisPage && barRoot.menuOpen

    ColumnLayout {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: padding
            
        spacing: padding

        Menu1Time {}
        Menu1Media {}

        Item { implicitHeight: padding }
        Rectangle { Layout.alignment: Qt.AlignHCenter; implicitWidth: parent.width / 2; implicitHeight: strokeWidth; color: theme.colors.white; opacity: 0.2 }
        Item { implicitHeight: padding }

        RowLayout {
            Layout.fillWidth: true
            spacing: padding

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 200
                
                color: "transparent"

                Shape_Outline { anchors.fill: parent; color: theme.colors.grey }
                //Shape_Focus { anchors.fill: parent; color: theme.colors.white }

                RowLayout {
                    anchors.top: parent.top
                    implicitWidth: parent.width
                    spacing: padding

                    Shape_4Star {
                        implicitWidth: 20
                        implicitHeight: 20

                        color: theme.colors.accent
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 20

                        color: theme.colors.accent
                        clip: true

                        Shape_4Star {
                            x: -(implicitWidth / 2)
                            anchors.verticalCenter: parent.verticalCenter

                            implicitWidth: parent.height
                            implicitHeight: parent.height

                            color: theme.colors.bg
                        }

                    }
                }

                Text {
                    anchors.centerIn: parent

                    font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10
                    color: theme.colors.white

                    text: "> idk what to put here <"
                }
            }

            Rectangle {
                
                Layout.fillHeight: true
                implicitWidth: 100

                color: theme.colors.bg
                clip: true

                Shape_Outline { anchors.fill: parent; color: theme.colors.white }
                Menu1Sphere {
                    x: padding * 2

                    implicitWidth: parent.height - (padding * 2);
                    implicitHeight: parent.height
                }
            }
        }

        Item { implicitHeight: padding }
        Rectangle { Layout.alignment: Qt.AlignHCenter; implicitWidth: parent.width / 2; implicitHeight: strokeWidth; color: theme.colors.white; opacity: 0.2 }
        Item { implicitHeight: padding }

        Item {
            Layout.fillWidth: true
            implicitHeight: tele.implicitHeight + (tele.anchors.margins * 2)

            visible: true

            Shape_Focus { anchors.fill: parent; color: theme.colors.white }
            Menu1Tele { id: tele }
        }
    }

    ColumnLayout {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: padding

        Text {
            font.family: theme.font.family; font.weight: 900; font.pointSize: 10
            color: theme.colors.grey
            
            text: " > SNEAKY TAGLINE..."
        }
    }

    ParallelAnimation {
        id: visibleAnim

        NumberAnimation { target: root; property: "implicitWidth"; from: 0; to: root.parent.width; duration: 400; easing.type: Easing.OutExpo }
        NumberAnimation { target: root; property: "implicitHeight"; from: 0; to: root.parent.height; duration: 400; easing.type: Easing.OutExpo }
    }

    onVisibleChanged: visibleAnim.restart()
}
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components
import qs.menu.widgets

Item {
    id: menuRoot

    anchors.fill: parent
    clip: true

    MenuBG_Grid {}
    Shape_Focus { anchors.fill: parent; color: theme.colors.white }

    Item {
        anchors.fill: parent
        anchors.margins: padding

        ColumnLayout {
            anchors.top: parent.top
            anchors.bottom: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            
            spacing: padding

            MenuTime {}
            MenuMedia {}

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

                    Shape_Outline { anchors.fill: parent; color: theme.colors.accent; opacity: 0.2 }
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
                }

                Rectangle {
                    
                    Layout.fillHeight: true
                    implicitWidth: 100

                    color: theme.colors.bg
                    clip: true

                    Shape_Outline { anchors.fill: parent; color: theme.colors.white }
                    MenuSphere {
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
                MenuTele { id: tele }
            }
        }
    }
}
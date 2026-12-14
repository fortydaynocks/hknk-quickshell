
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell.Widgets

import qs.bar.widgets
import qs.menu

Scope {
    id: barRoot

    property int barSize: 28
    property int detailsSize: 20
    property int menuSize: barSize * 18
    property int borderSize: 20

    property int padding: 4
    property int strokeWidth: 2

    property bool menuOpen: false

    Variants {
        model: Quickshell.screens

        delegate: Component {
            Scope {
                required property var modelData

                PanelWindow {
                    id: panel
                    screen: modelData

                    anchors.top: true
                    anchors.bottom: true
                    anchors.left: true

                    implicitWidth: panelLayout.implicitWidth

                    color: "transparent"

                    RowLayout {
                        id: panelLayout
                        anchors.fill: parent

                        spacing: 0

                        Rectangle {
                            implicitHeight: parent.height
                            implicitWidth: barRoot.menuOpen ? menuSize : 0
                            
                            color: theme.colors.bg

                            Menu {}
                        }

                        Rectangle { Layout.fillHeight: true; implicitWidth: padding; color: theme.colors.bg; visible: barRoot.menuOpen }
                        
                        Rectangle {
                            id: barSidebar

                            Layout.fillHeight: true
                            implicitWidth: barSize

                            color: theme.colors.bg
                            
                            clip: true

                            ColumnLayout {
                                anchors.top: parent.top
                                anchors.horizontalCenter: parent.horizontalCenter
                                spacing: padding

                                Text {
                                    Layout.alignment: Qt.AlignHCenter
                                    font.family: theme.fontBlack; font.weight: 900; font.pointSize: 20; lineHeight: 0.5

                                    color: theme.colors.accent

                                    text: "✦\n✦\n✦"
                                }

                                BarTime {}
                                BarTray {}
                            }

                            ColumnLayout {
                                anchors.centerIn: parent
                                spacing: padding

                                BarHypr {}
                            }

                            ColumnLayout {
                                anchors.bottom: parent.bottom
                                anchors.horizontalCenter: parent.horizontalCenter
                                spacing: padding

                                BarMedia {}
                                Rectangle { Layout.alignment: Qt.AlignHCenter; implicitWidth: parent.width - (padding * 2); implicitHeight: strokeWidth; color: theme.colors.dark2 }
                                BarGauges {}
                                BarAudio {}
                                BarBluetooth {}
                                BarNetwork {}
                                Rectangle { visible: battery; Layout.alignment: Qt.AlignHCenter; implicitWidth: parent.width - (padding * 2); implicitHeight: strokeWidth; color: theme.colors.dark2 }
                                BarBattery {}

                                BarMenuButton { id: barMenuButton }
                            }
                            
                            Rectangle {
                                id: barOverlay

                                anchors.top: parent.top

                                implicitWidth: parent.width
                                implicitHeight: barRoot.menuOpen ? panel.height - barMenuButton.height : 0
                                
                                color: theme.colors.accent
                                clip: true

                                BarPower { anchors.centerIn: parent }

                                Item {
                                    y: (labelSidebar.implicitWidth / 2) + padding
                                    anchors.horizontalCenter: parent.horizontalCenter

                                    Text {
                                        id: labelSidebar

                                        anchors.centerIn: parent
                                        rotation: -90

                                        font.family: theme.fontBlack; font.weight: 800; font.pointSize: 15

                                        color: theme.colors.bg
                                        text: "SIDEBAR"
                                    }
                                }
                                
                                Behavior on implicitHeight { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                            }
                        }
                    }
                }

                PanelWindow { screen: modelData; anchors.top: true; anchors.left: true; anchors.right: true; implicitHeight: strokeWidth; color: theme.colors.accent }
                PanelWindow { screen: modelData; anchors.bottom: true; anchors.left: true; anchors.right: true; implicitHeight: strokeWidth; color: theme.colors.accent }
                PanelWindow { screen: modelData; anchors.top: true; anchors.bottom: true; anchors.left: true; implicitWidth: strokeWidth; color: theme.colors.accent } // visible: !barRoot.menuOpen;
                PanelWindow { screen: modelData; anchors.top: true; anchors.bottom: true; anchors.right: true; implicitWidth: strokeWidth; color: theme.colors.accent }
            }
        }
    }

    function toggleMenu(toggle = null) {
        if (toggle) {
            barRoot.menuOpen = toggle
        } else {
            barRoot.menuOpen = !barRoot.menuOpen
        }
    }

    //  COMMAND TO SHOW MENU    --  [  qs ipc call menu toggle ]
    IpcHandler {
        target: "bar"

        function toggle() {
            barRoot.toggleMenu()
            
        }
    }
}
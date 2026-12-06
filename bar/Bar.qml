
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

    property int barSize: 26
    property int menuSize: 300
    property int borderSize: 20

    property int padding: 4
    property int strokeWidth: 2

    property bool menuOpen: false

    Variants {
        model: Quickshell.screens

        delegate: Component {
            Scope {
                required property var modelData

                //PanelWindow { id: gapTop; screen: modelData; anchors.top: true; anchors.left: true; anchors.right: true; implicitHeight: borderSize; color: theme.colors.bg
                    //Rectangle { anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter; implicitWidth: (parent.width - (borderSize * 2)) + strokeWidth; implicitHeight: strokeWidth; color: theme.colors.stroke }
                
                    //StuffTop {}
                //}
                //PanelWindow { id: gapBottom; screen: modelData; anchors.bottom: true; anchors.left: true; anchors.right: true; implicitHeight: borderSize; color: theme.colors.bg
                    //Rectangle { anchors.top: parent.top; anchors.horizontalCenter: parent.horizontalCenter; implicitWidth: (parent.width - (borderSize * 2)) + strokeWidth; implicitHeight: strokeWidth; color: theme.colors.stroke }
                
                    //StuffBottom {}
                //}
                //PanelWindow { id: gapLeft; screen: modelData; anchors.top: true; anchors.bottom: true; anchors.left: true; implicitWidth: borderSize; color: theme.colors.bg
                    //exclusiveZone: barSize + borderSize
                    //Rectangle { anchors.right: parent.right; anchors.verticalCenter: parent.verticalCenter; implicitWidth: strokeWidth; implicitHeight: parent.height; color: theme.colors.stroke }
                //}
                //PanelWindow { id: gapRight; screen: modelData; anchors.top: true; anchors.bottom: true; anchors.right: true; implicitWidth: borderSize; color: theme.colors.bg
                    //Rectangle { anchors.left: parent.left; anchors.verticalCenter: parent.verticalCenter; implicitWidth: strokeWidth; implicitHeight: parent.height; color: theme.colors.stroke }
                //}

                PanelWindow {
                    id: panel
                    screen: modelData

                    anchors.top: true
                    anchors.bottom: true
                    anchors.left: true

                    //margins.top: padding
                    //margins.bottom: padding
                    //margins.left: padding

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
                            

                        }

                        Item { implicitWidth: padding; visible: barRoot.menuOpen }
                        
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

                                BarTime {}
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

                                BarGauges {}
                                BarBluetooth {}
                                BarNetwork {}
                                BarMenuButton { id: barMenuButton }
                            }

                            Item {
                                anchors.fill: parent
                                anchors.margins: padding * 2

                                RowLayout {
                                    anchors.fill: parent
                                    spacing: padding

                                    //  TOP
                                    RowLayout {
                                        spacing: padding

                                        Layout.alignment: Qt.AlignLeft
                                        Layout.fillWidth: true

                                        //BarTime {}
                                        //BarTray {}
                                        //Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: theme.colors.dark2; text: "[" }
                                    }

                                    //  CENTER
                                    RowLayout {
                                        spacing: padding

                                        Layout.alignment: Qt.AlignHCenter
                                        Layout.fillWidth: true

                                        //BarHypr {}

                                        
                                    }

                                    //  BOTTOM
                                    RowLayout {
                                        spacing: padding
                                        
                                        Layout.alignment: Qt.AlignRight
                                        Layout.fillWidth: true
                                        
                                        
                                        //BarStats {}
                                        //Text { font.family: theme.font.family; font.weight: 900; font.pointSize: 10; color: theme.colors.dark2; text: "]" }
                                    }
                                }

                                Behavior on implicitWidth { NumberAnimation { duration: 200; easing.type: Easing.OutCirc } }
                            }
                            
                            Item {
                                x: barSize * 1.5
                                anchors.verticalCenter: parent.verticalCenter

                                Text {
                                    anchors.centerIn: parent
                                    rotation: -90
                                    
                                    font.family: theme.font.family
                                    font.weight: 900
                                    font.pointSize: 80
                                    font.letterSpacing: 20

                                    color: "transparent"
                                    style: Text.Outline
                                    styleColor: theme.colors.accent
                                    opacity: 0

                                    text: "󱎘󱎘󱎘󱎘"
                                }
                            }
                            
                            Rectangle {
                                id: barOverlay

                                anchors.top: parent.top

                                implicitWidth: parent.width
                                implicitHeight: barRoot.menuOpen ? panel.height - barMenuButton.height - padding : 0
                                
                                color: theme.colors.accent
                                clip: true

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

                PanelWindow {
                    id: panelOld
                    screen: modelData

                    property bool menuShowing: false

                    anchors.top: true
                    anchors.bottom: true
                    anchors.left: true

                    margins.left: -barSize
                    exclusiveZone: 0
                    implicitWidth: barSize

                    color: "transparent"
                    focusable: true

                    visible: false
                    
                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.right: parent.right

                        implicitWidth: parent.width - padding
                        implicitHeight: parent.height - (padding * 2)

                        border.width: strokeWidth
                        border.color: theme.colors.stroke

                        color: theme.colors.bg

                        //Hypr { anchors.centerIn: parent }

                        WrapperItem {
                            anchors.fill: parent
                            margin: padding

                            ColumnLayout {
                                implicitWidth: parent.width
                                spacing: padding
                                
                                ColumnLayout {
                                    Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                                    implicitWidth: parent.width
                                    spacing: padding
                                    
                                    //Item {}
                                    //MenuButton { Layout.alignment: Qt.AlignHCenter }
                                    //Item {}
                                    //Time {}
                                    //Notifs {}
                                    //Separator { text: ""; color: theme.colors.dark2; Layout.alignment: Qt.AlignHCenter }
                                }

                                ColumnLayout {
                                    //Layout.alignment: Qt.AlignCenter
                                    implicitWidth: parent.width
                                    spacing: padding

                                    
                                }

                                ColumnLayout {
                                    spacing: padding
                                    Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom

                                    //Media {}

                                    //BarWiFi {}

                                    //Bluetooth {}
                                    //Separator { text: ""; color: theme.colors.dark2; Layout.alignment: Qt.AlignHCenter }
                                    //SystemTray {}
                                    //Separator { text: ""; color: theme.colors.dark2; Layout.alignment: Qt.AlignHCenter }
                                    //Power {}
                                    //Item {}
                                }
                            }
                        }
                    }

                    //Menu {}
                }

                PanelWindow { screen: modelData; anchors.top: true; anchors.right: true; implicitWidth: screen.width - panel.width; implicitHeight: strokeWidth; color: theme.colors.accent }
                PanelWindow { screen: modelData; anchors.bottom: true; anchors.right: true; implicitWidth: screen.width - panel.width; implicitHeight: strokeWidth; color: theme.colors.accent }
                PanelWindow { screen: modelData; anchors.top: true; anchors.bottom: true; anchors.left: true; implicitWidth: strokeWidth; color: theme.colors.accent }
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
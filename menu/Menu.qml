import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components

import qs.menu.page1
import qs.menu.page2

Item {
    id: menuRoot

    property int menuPage: 2

    anchors.fill: parent
    clip: true

    MenuBG_Grid {}

    RowLayout {
        anchors.fill: parent
        spacing: padding

        Item {
            Layout.fillHeight: true
            implicitWidth: 30

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: padding
                spacing: padding * 2

                MenuNav { thisPage: 1; icon: "󰍜"; title: "MENU" }
                MenuNav { thisPage: 2; icon: "󰎇"; title: "MEDIA" }
                MenuNav { thisPage: 3; icon: "󰌘"; title: "CONNECTIONS" }
                MenuNav { thisPage: 4; icon: ""; title: "INFO" }

                Item { Layout.fillHeight: true }
                Item {
                    Layout.fillWidth: true
                    implicitHeight: labelNav.implicitWidth + (padding * 2)

                    Text {
                        id: labelNav

                        anchors.centerIn: parent
                        rotation: -90

                        font.family: theme.fontBlack; font.weight: 400; font.pointSize: 10

                        color: theme.colors.white
                        text: "NAVIGATION"
                    }
                }
            }
        }

        Rectangle {
            Layout.fillHeight: true
            implicitWidth: strokeWidth
            
            color: theme.colors.grey
        }
    
        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            clip: true
            
            Shape_Focus { anchors.fill: parent; color: theme.colors.white }

            Item {
                anchors.fill: parent
                
                Menu1 {}
                Menu2 {}
            }
        }
    }
}   
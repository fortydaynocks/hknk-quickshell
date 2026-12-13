import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components
import qs.menu.page1

Item {
    id: root

    property int thisPage: 2

    anchors.centerIn: parent

    implicitWidth: parent.width
    implicitHeight: parent.height

    visible: menuRoot.menuPage == thisPage && barRoot.menuOpen

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: padding
            
        spacing: padding

        Menu2Title {}
        Menu2Vinyl { id: vinyl }
        Item { implicitHeight: (vinyl.width / 2) + 30 }
        Menu2Control {}
        Menu2Cava {}
    }

    ParallelAnimation {
        id: visibleAnim

        NumberAnimation { target: root; property: "implicitWidth"; from: 0; to: root.parent.width; duration: 400; easing.type: Easing.OutExpo }
        NumberAnimation { target: root; property: "implicitHeight"; from: 0; to: root.parent.height; duration: 400; easing.type: Easing.OutExpo }
    }

    onVisibleChanged: visibleAnim.restart()
}
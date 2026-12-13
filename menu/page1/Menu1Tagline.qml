
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

Text {
    id: root

    property var itemTarget: root

    FileView {
        id: taglineData
        path: Quickshell.shellPath("data/taglines.json")

        property var data: JSON.parse(taglineData.text())

        watchChanges: true
        blockLoading: true

        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        adapter: JsonAdapter {}
    }

    font.family: theme.font.family; font.weight: 900; font.pointSize: 10
    color: theme.colors.accent
    
    text: " > ..."

    Connections {
        target: itemTarget
        
        function onVisibleChanged() {
            if (barRoot.menuOpen == true) {
                root.text = " > " + taglineData.data[Math.floor(Math.random() * taglineData.data.length)]
            }
        }
    }
}
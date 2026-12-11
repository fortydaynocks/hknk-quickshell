import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

Item {
    id: root

    property int gridSize: 20

    anchors.fill: parent
    opacity: 0.1

    Canvas {
        id: grid

        anchors.fill: parent

        onPaint: {
            let ctx = getContext("2d")

            ctx.clearRect(0, 0, grid.width, grid.height)
            ctx.strokeStyle = theme.colors.white
            ctx.fillStyle = theme.colors.white
            ctx.lineWidth = 1

            for (let x = 0; x < grid.width; x += root.gridSize) {
                //ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, grid.height); ctx.stroke()
                ctx.beginPath(); ctx.moveTo(x, 0); ctx.arc(x, 0, 1, 0, 2 * Math.PI); ctx.closePath(); ctx.fill(); ctx.stroke()

                    for (let y = root.gridSize; y < grid.height; y += root.gridSize) {
                    //ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(grid.width, y); ctx.stroke()
                    ctx.beginPath(); ctx.moveTo(x, y); ctx.arc(x, y, 1, 0, 2 * Math.PI); ctx.closePath(); ctx.fill(); ctx.stroke()
                }
            }
        }
    }
}
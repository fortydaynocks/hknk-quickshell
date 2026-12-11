import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import Quickshell.Widgets

import qs.components

//  x=Rcos(ϕ)cos(θ), y=Rsin(ϕ), z=Rcos(ϕ)sin(θ)

Item {
    id: root

    implicitWidth: parent.width
    implicitHeight: parent.height

    visible: barRoot.menuOpen

    Canvas {
        id: canvas

        anchors.fill: parent

        property var dotSize: 1
      
        property var divisions: 12
        property var points: 40
        property var rot: 0
        property var tilt: 0

        property var rotX: 0
        property var rotY: -20

        function drawPoint(ctx, x, y, z) {
            x += canvas.width / 2
            y += canvas.height / 2

            let factor = Math.abs(1 - (z / width))
            let usedColor = colorLerp(theme.colors.accent, theme.colors.white, (factor / 2))

            ctx.fillStyle = usedColor

            ctx.beginPath()
            ctx.moveTo(x, y)
            ctx.arc(x, y, dotSize * factor, 0, 2 * Math.PI)
            ctx.closePath()
            ctx.fill()
            ctx.stroke()
        }

        onPaint: {
            let ctx = getContext("2d")
            ctx.clearRect(0, 0, canvas.width, canvas.height)
            ctx.strokeStyle = "transparent"
            ctx.lineWidth = 0

            let radius = Math.min(canvas.width, canvas.height) / 2

            for (let i = 0; i < divisions; i++) {
                let phi = (Math.PI * i) / divisions

                for (let j = 0; j < divisions; j++) {
                    let theta = (2 * Math.PI * j) / divisions

                    let usedRotX = rotX * (Math.PI / 180)
                    let usedRotY = rotY * (Math.PI / 180)

                    let x = radius * Math.sin(phi) * Math.cos(theta)
                    let y = radius * Math.cos(phi)
                    let z = radius * Math.sin(phi) * Math.sin(theta)

                    let xRot = (x * Math.cos(usedRotX)) - (z * Math.sin(usedRotX))
                    let zRot = (x * Math.sin(usedRotX)) + (z * Math.cos(usedRotX))
                    let yRot = (y * Math.cos(usedRotY)) + (zRot * Math.sin(usedRotY))
                    let depth = (y * Math.sin(usedRotY)) + (zRot * Math.cos(usedRotY))

                    let posX = radius * xRot
                    let posY = radius * yRot

                    drawPoint(ctx, xRot, yRot, zRot)
                }
            }
        }

        NumberAnimation {
            loops: Animation.Infinite
            running: true

            target: canvas
            property: "rotX"

            from: 0
            to: 360

            duration: 10000
        }
        
        onRotXChanged: requestPaint()
        onRotYChanged: requestPaint()
    }
}
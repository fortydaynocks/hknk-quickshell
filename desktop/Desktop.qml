
import Quickshell
import Quickshell.Io
import QtQuick

import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell.Widgets

import qs.desktop.widgets

Scope {
    id: root

    Variants {
        model: Quickshell.screens;

        delegate: Component {
            Scope {
                required property var modelData

                PanelWindow {
                    id: desktopPanel
                    screen: modelData

                    anchors.top: true
                    anchors.bottom: true
                    anchors.left: true
                    anchors.right: true

                    exclusiveZone: 0
                    aboveWindows: false

                    color: "transparent"

                    Item {
                        anchors.centerIn: parent

                        implicitWidth: parent.width - (padding * 8)
                        implicitHeight: parent.height - (padding * 8)
                
                        Displays { anchors.top: parent.top; anchors.left: parent.left }
                        Time { anchors.top: parent.top; anchors.right: parent.right }
                        Telemetry { anchors.bottom: parent.bottom; anchors.left: parent.left }
                        Info { anchors.bottom: parent.bottom; anchors.right: parent.right }

                        Colors { anchors.bottom: parent.bottom; anchors.horizontalCenter: parent.horizontalCenter }
                        BigText { anchors.verticalCenter: parent.verticalCenter; anchors.right: parent.right }
                    }

                    Canvas {
                        id: wallpaperSampler
                        width: 1920
                        height: 1080
                        visible: false
                        renderTarget: Canvas.Image

                        property var hasImageLoaded: false
                        property var sampleColor: Qt.rgba(0, 0, 0, 0)

                        function sample(x, y, w, h) {
                            let context = getContext("2d")
                            context.drawImage(myData.wallpaper, 0, 0, width, height)
                            let data = context.getImageData(x, y, w, h).data
                            let color = Qt.rgba(data[0] / 255, data[1] / 255, data[2] / 255, data[3] / 255)
                            let percievedBrightness = (0.2126 * color.r) + (0.7152 * color.g) + (0.0722 * color.b)

                            //console.log("hi")
                            //console.log(color.hsvValue)
                            return color.hsvValue || 0
                        }

                        function getAreaBrightness(item) {
                            let wallpaper = myData.wallpaper
                            let itemPos = item.mapToGlobal(-desktopPanel.screen.x, -desktopPanel.screen.y)
                            
                            let brightness = wallpaperSampler.sample(itemPos.x, itemPos.y, item.width, item.height)
                            console.log(brightness)
                            return brightness
                        }
                        
                        onPaint: { console.log("e3") }
                        onImageLoaded: { console.log("e2"); requestPaint() }
                        Component.onCompleted: { loadImage(myData.wallpaper) }

                        Connections { target: myData; function onWallpaperChanged() { console.log("e"); wallpaperSampler.loadImage(myData.wallpaper) } }
                    }

                    
                }
            }
        }
    }
}
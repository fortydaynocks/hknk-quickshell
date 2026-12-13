
//@ pragma UseQApplication
// must remain commented. used for system tray functionality.

import Quickshell
import Quickshell.Io
import QtQuick

import Quickshell.Services.Mpris
import Quickshell.Services.UPower
import Quickshell.Hyprland
import Quickshell.Bluetooth
import Quickshell.Services.Pipewire
import Quickshell.Networking

import qs.theme
import qs.bar
import qs.desktop
import qs.components

Scope {
    id: shellRoot

    // PATHS
    property var themePath: Quickshell.shellPath("data/theme.json")
    property var themesPath: Qt.resolvedUrl("theme/themes")
    property var dataPath: Quickshell.shellPath("data/myData.json")
    property string hellwalPath: Quickshell.shellPath("./theme/hellwalColors.json")
    property var wallpapers: Qt.resolvedUrl("theme/wallpapers")

    //  THEMING
    property var theme: ThemeManager.theme
    property var themeColors: ThemeManager.themeColors
    
    property var normalFont: ThemeManager.normalFont
    property var lightFont: ThemeManager.normalFont
    property var smallFont: ThemeManager.smallFont
    property var bigFont: ThemeManager.bigFont

    property int padding: 4
    property int strokeWidth: 2

    //  TIME
    property string timeH: ""
    property string timeM: ""
    property string date: ""

    //  ----------------------------------------------------------------------------------------- |
    //  MEDIA
    property var media: {
        let player = Mpris.players.values[Mpris.players.values.length - 1]
        if (player && player.canControl == true && player.canPlay == true) {
            return player
        }

        return null   
    }
    property var media_artist: media ? media.trackArtist : "no artist"
    property var media_title: media ? media.trackTitle : "Unnamed"
    property var media_artPlaceholder: Quickshell.shellPath("images/audio-placeholder.png")
    property var media_art: media ? media.trackArtUrl : media_artPlaceholder
    property var media_playing: media ? media.isPlaying : false

    property var mediaColor: Qt.lighter(colorQ.getMediaColorsAdj()[1], 1.5) || theme.colors.white

    Behavior on mediaColor { ColorAnimation { duration: 2000; easing.type: Easing.OutCirc }}

    ColorQuantizer {
        id: colorQ
        source: media_art || media_artPlaceholder

        depth: 1
        rescaleSize: 32

        function getMediaColors() { return colorQ.colors }

        function getMediaColorsAdj() {
            let colors = getMediaColors()
            let newColors = []
            let minValue = 0.5

            for (let color of colors) {
                let newColor = Qt.hsva(color.hsvHue, color.hsvSaturation, Math.max(color.hsvValue, minValue), color.a)
                newColors.push(newColor)
            }

            return newColors
        }
    }

    Connections {
        target: media

        function onTrackArtUrlChanged () {
            if (!media) { return }

            var newArt = media.trackArtUrl
            if (newArt && newArt != "") { media_art = newArt }

        }
    }
    
    //  ----------------------------------------------------------------------------------------- |
    //  BATTERY

    property var battery: UPower.displayDevice.isLaptopBattery ? UPower.displayDevice : null
    property real batteryPercentage: battery ? battery.percentage : 0
    property var batteryState: battery ? battery.state : null
    property int maxBatteryPercentage: 100

    property real battery_percentage: battery ? battery.percentage : 0
    property var battery_state: battery ? battery.state : null
    property int battery_maxPercentage: 100
    property int battery_low: battery_percentage <= 0.2
    property int battery_critical: battery_percentage <= 0.1
    property int battery_charging: battery_state == UPowerDeviceState.Charging

    //  ----------------------------------------------------------------------------------------- |
    //  NETWORK

    property var network_device: {
        for (let foundNetworkDevice of Networking.devices.values) {
            if (foundNetworkDevice.connected == true) {
                return foundNetworkDevice
            }
        }
    }

    property var network: {
        for (let foundNetwork of network_device.networks.values) {
            if (foundNetwork.connected == true) {
                return foundNetwork
            }
        }
    }
    
    property bool hasNetwork: Networking.connectivity != (NetworkConnectivity.None || NetworkConnectivity.Unknown)
    property string network_name: network.name || "DSCN."

    property bool censorNetworkName: false

    //  ----------------------------------------------------------------------------------------- |
    //  BLUETOOTH

    property var btDevices: Bluetooth.devices.values

    //  ----------------------------------------------------------------------------------------- |
    //  MEMORY

    property real memoryUsed: 1
    property real memoryTotal: 1

    Process {
        id: processMemoryUsed

        command: ["sh", "-c", "free --si | awk '/^Mem:/ {print $3}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: memoryUsed = (Number(text.trim()) / 1000000).toFixed(1)
            
        }
    }

    Process {
        id: processMemoryTotal

        command: ["sh", "-c", "free --si | awk '/^Mem:/ {print $2}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: memoryTotal = (Number(text.trim()) / 1000000).toFixed(1)
        }
    }

    Timer { interval: 500; running: true; repeat: true; onTriggered: { processMemoryUsed.running = true; processMemoryTotal.running = true } }

    //  ----------------------------------------------------------------------------------------- |
    //  DISK

    property real diskLeft: 1
    property real diskTotal: 1
    
    Process {
        id: processDiskLeft

        command: ["bash", "-c", "df | awk 'NR==2 {print $4}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: diskLeft = (Number(text.trim()) / 1048576).toFixed(1)
        }
    }

    Process {
        id: processDiskTotal

        command: ["bash", "-c", "df | awk 'NR==2 {print $2}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: diskTotal = (Number(text.trim()) / 1048576).toFixed(1)
        }
    }


    Timer { interval: 500; running: true; repeat: true; onTriggered: { processDiskLeft.running = true; processDiskTotal.running = true } }
    
    //  ----------------------------------------------------------------------------------------- |
    //  AUDIO

    property bool audio_volumeMuted: Pipewire.defaultAudioSink.audio.muted
    property int audio_volume: Math.round(Pipewire.defaultAudioSink.audio.volume * 100)

    PwObjectTracker { objects: [Pipewire.defaultAudioSink] }

    //  ----------------------------------------------------------------------------------------- |
    //  HYPRLAND

    property var hyprMonitors: Hyprland.monitors
    property var hyprThisMonitor: Hyprland.focusedMonitor
    
    //  ----------------------------------------------------------------------------------------- |
    //  UPTIME

    property string uptime: ""

    Process {
        id: processUptime

        command: ["bash", "-c", "uptime | awk ' {print $1}'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: uptime = Qt.formatTime(text.trim(), "hh'h' mm'm' ss's'").toUpperCase()
        }
    }

    Timer { interval: 1000; running: true; repeat: true; onTriggered: { processUptime.running = true } }

    //  OTHER
    property bool doRGBColors: true

    //  OBJECTS
    Bar {}
    //Desktop {}

    //  DATA
    FileView {
        id: dataJson
        path: dataPath

        watchChanges: true
        blockLoading: true

        onFileChanged: reload()
        onAdapterUpdated: writeAdapter()

        adapter: JsonAdapter {
            id: myData

            property string chosenTheme: ""
            property int chosenThemeIndex: 0
            property string wallpaper: ""
        }
    }

    FileView {
        id: themeFV
        path: themePath

        watchChanges: true

        onFileChanged: { reload(); updateColors() }
    }

    //  THEME SWITCHING
    //function reload(hard = false) {
        //Quickshell.reload(hard)
    //}
    function trimmedColor(color) {
       
    }

    function cmd(doThis) {
        Quickshell.execDetached( { command: ["sh", "-c", doThis] } )
    }

    Process {
        id: configEditor

        property var commandQueue: []

        command: []

        onExited: {
            if (commandQueue.length > 0) {
                configEditor.command = configEditor.commandQueue[0]
                configEditor.running = true

                configEditor.commandQueue.shift()
            }
        }

        function addCommand(cmd) {
            configEditor.commandQueue.push(cmd)

            if (!configEditor.running) {
                console.log(configEditor.commandQueue.toString())
                configEditor.command = cmd
                configEditor.running = true

            }
        }

        function edit(configPath, parameter,  denominator = "=", value, mode = "fuzzelColor") {
            if (!configPath) { return }

            let patchedValue = value

            if (mode == "fuzzelColor") {
                patchedValue = patchedValue.toString().replace("#", "")
                if (patchedValue.length == 8) {
                    patchedValue = patchedValue.slice(2, patchedValue.length) + patchedValue.slice(0, 2)
                }
                else {
                    patchedValue += "ff"
                }
            }

            if (mode == "kittyColor") {
                if (patchedValue.length >= 8) {
                    patchedValue = "#" + patchedValue.slice(3, patchedValue.length)
                }
            }

            console.log("during: ", parameter, "=", value)
            configEditor.addCommand(["sh", "-c", "sed -i 's/" + parameter + denominator + ".*/" + parameter + denominator + patchedValue + "/' " + configPath])
        }
    }

    

    function updateTheme(wallpaper) {
        myData.wallpaper = wallpaper

        //cmd("swaybg -i " + wallpaper)
        cmd("awww img '" + wallpaper + "' --transition-type center --transition-duration 1")
        cmd("hellwal -i " + wallpaper)
        cmd("hellwal -i '" + wallpaper + "' -j > " + hellwalPath)
    }

    function updateColors() {
        //  RUNS AFTER THE THEME FILE'S CONTENT IS UPDATED

        //  HYPRLAND
        cmd("hyprctl reload")

        //  FUZZEL
        //Quickshell.execDetached( { command: ["sh", "-c",
            //"sed -i 's/background=.*/background=" + theme.colors.bg + "/' ~/.config/fuzzel/fuzzel.ini"
        //] } )
        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "background", "=", theme.colors.bg, "fuzzelColor")
        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "border", "=", theme.colors.accent, "fuzzelColor")

        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "text", "=", theme.colors.accent, "fuzzelColor")
        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "match", "=", theme.colors.accent2, "fuzzelColor")

        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "selection", "=", theme.colors.accent2, "fuzzelColor")
        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "selection-text", "=", theme.colors.dark3, "fuzzelColor")
        configEditor.edit("~/.config/fuzzel/fuzzel.ini", "selection-match", "=", theme.colors.bg, "fuzzelColor")

        //Quickshell.execDetached( { command: ["sh", "-c", "sed -i 's/background=.*/background=" + fuzzelColor(themeData.colors.bg) + "/' ~/.config/fuzzel/fuzzel.ini"] } )
        //Quickshell.execDetached( { command: ["sh", "-c", "sed -i 's/border=.*/border=" + fuzzelColor(themeData.colors.stroke) + "/' ~/.config/fuzzel/fuzzel.ini"] } )
        //Quickshell.execDetached( { command: ["sh", "-c", "sed -i 's/text=.*/text=" + fuzzelColor(themeData.colors.dark3) + "/' ~/.config/fuzzel/fuzzel.ini"] } )

        //Quickshell.execDetached( { command: ["sh", "-c", "sed -i 's/selection=.*/selection=" + fuzzelColor(themeData.colors.dark3) + "/' ~/.config/fuzzel/fuzzel.ini"] } )

        //cmd("kitten @ set-colors background=" + trimmedColor(themeData.colors.background))
        //cmd("kitten @ set-colors foreground=" + trimmedColor(themeData.colors.dark3))
        
        //  HYPRLAND    --  UPDATED ABOVE, WEHN THE THEME CHANGES
        //Quickshell.execDetached( { command: ["sh", "-c", "hyprctl reload"] } )
    
        //  RGB
        if (doRGBColors) { cmd("/home/hekkenok/.config/quickshell/scripts/openRGBColors.sh") }
    }

    function colorLerp(colorA, colorB, alpha) {
        let newColor = Qt.rgba(0, 0, 0, 0)
        colorA = Qt.color(colorA) || Qt.rgba(0, 0, 0, 0)
        colorB = Qt.color(colorB) || Qt.rgba(0, 0, 0, 0)
    
        newColor.r = colorA.r + ((colorB.r - colorA.r) * alpha)
        newColor.g = colorA.g + ((colorB.g - colorA.g) * alpha)
        newColor.b = colorA.b + ((colorB.b - colorA.b) * alpha)
        newColor.a = colorA.a + ((colorB.a - colorA.a) * alpha)

        return newColor
    }

    //  TIME
    Process {
        id: timeProcessH

        command: ["bash", "-c", "date '+%H'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: timeH = text.trim()
        }
    }

    Process {
        id: timeProcessM

        command: ["bash", "-c", "date '+%M'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: timeM = text.trim()
        }
    }

    Process {
        id: dateProcess

        command: ["bash", "-c", "date '+%a %d %b'"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: date = text.trim()
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            timeProcessH.running = true
            timeProcessM.running = true
            dateProcess.running = true
        }
    }
    
    Connections {
        target: Quickshell

        function onReloadCompleted() {
            //console.log(myData.wallpaper)
            //let wpPath = "/home/hekkenok/.config/quickshell/theme/wallpapers/wallhaven-ex2yvo.png"
            //updateTheme(myData.wallpaper)

        }
    } 
}
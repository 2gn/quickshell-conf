import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs.services

Scope {

    id: root

    property QtObject audio: Audio.sink?.audio
    property bool isMuted: audio.muted
    property double volume: audio.volume

    LazyLoader {
        active: root.shouldShowOsd

        OSDBase {
            value: volume  
            desc: "Volume"
            iconPath: (isMuted ? "/usr/share/icons/breeze-dark/status/24/audio-volume-muted-symbolic.svg" : "/usr/share/icons/breeze-dark/status/24/audio-volume-high-symbolic.svg")
            // iconPath: (isMuted ? Quickshell.iconPath("audio-volume-muted-symbolic.svg") : Quickshell.iconPath("audio-volume-high-symbolic.svg"))
        }
    }
    Connections {
        target: audio ?? null

        function onVolumeChanged() {
            root.shouldShowOsd = true;
            hideTimer.restart();
        }

        function onMutedChanged() {
            root.shouldShowOsd = true;
            hideTimer.restart();
        }
    }

    property bool shouldShowOsd: false

    Timer {
        id: hideTimer
        interval: 1000
        onTriggered: root.shouldShowOsd = false
    }

    
}


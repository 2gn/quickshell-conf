import Quickshell
import Quickshell.Io
import QtQuick
import Niri 0.1

import "modules"
import "modules/OSD"
import "modules/bar"
import "modules/sidebarLeft"

ShellRoot {
    Niri {
        id: niri
        Component.onCompleted: connect()

        onConnected: () => {
            console.log("Connected to niri")        
        }
        onErrorOccurred: function(error) {
            console.error("Niri error:", error)
        }
    }
    BatteryMonitor {}
    Bar {}
    VolumeOSD {}
    BrightnessOSD {}
    SidebarLeft {}
}



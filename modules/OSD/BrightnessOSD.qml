import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs.services

Scope {

    id: root

    LazyLoader {
        active: root.shouldShowOsd

        OSDBase {
            value: Backlight.brightness
            desc: "Brightness"
            iconPath: "/usr/share/icons/breeze-dark/actions/24/brightness-high-symbolic.svg"
        }
    }
    Connections {
        target: Backlight ?? null

        function onBrightnessChanged() {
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


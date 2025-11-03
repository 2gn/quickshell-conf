pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root
    property real brightness: 1
    property int maximum: 1
    property real animatedBrightness: 1

    signal onBrightnessChanged(int brightness);

    FileView {
        watchChanges: true
        path: "/sys/class/backlight/intel_backlight/max_brightness"
        onFileChanged: reload()
        onLoaded: root.maximum = parseInt(text())
    }

    FileView {
        watchChanges: true
        path: "/sys/class/backlight/intel_backlight/actual_brightness"
        onFileChanged: () => {
            root.onBrightnessChanged(root.brightness);
            reload();
        }
        onLoaded: () => {
            root.brightness = parseInt(text()) / root.maximum
            root.animatedBrightness = parseInt(text()) / root.maximum
        }
    }

    Behavior on animatedBrightness {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutSine
        }
    }
}

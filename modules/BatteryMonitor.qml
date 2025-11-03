import Quickshell
import Quickshell.Services.UPower
import QtQuick
import qs.services

Scope {
    id: root

    Connections {
        target: UPower
        function onOnBatteryChanged(): void {
            if (UPower.onBattery) {
                Quickshell.execDetached({
                    command: ["notify-send", "Charger Disconnected", "Battery is discharging"]
                })
            } else {
                Quickshell.execDetached({
                    command: ["notify-send", "Charger Connected", "Battery is charging"]
                })
            }
        }
    }

    Connections {
        target: UPower.displayDevice

        function onPercentageChanged(): void {
            if (!UPower.onBattery) return;

            const p = UPower.displayDevice.percentage;

            if (p <= 20) {
                Quickshell.execDetached({
                    command: ["notify-send", "Battery low", "Hey bruh I'm so hungry"]
                })
            } else if (p <= 10) {
                Quickshell.execDetached({
                    command: ["notify-send", "Battery very low", "Hey uh can you just start finding the charger alreday?"]
                })
            } else if (p <= 5) {
                Quickshell.execDetached({
                    command: ["notify-send", "Battery extreamely low", "HURRY UP! PLUG ME IN!"]
                })
            } else if (p <= 1) {
                Quickshell.execDetached({
                    command: ["notify-send", "It's over", "You leap what you sow. I'm SHUTTING DOWN"]
                })
            }
        }
    }

}

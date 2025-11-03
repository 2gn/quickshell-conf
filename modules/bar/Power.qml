import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.UPower

Rectangle {
    color: "#111"
    height: 30
    width: 150
    radius: 50

    property var onBatteryStateColor: UPower.displayDevice.percentage >= 20 ? "red" : "#222"

    RowLayout {
        anchors {
            verticalCenter: parent.verticalCenter
            horizontalCenter: parent.horizontalCenter
        }
        Text {
            id: powerDisplay
            text: "󱐌 " + Number(UPower.displayDevice.percentage * 100).toFixed(0) + "%"
            color: "#FFF"
            font.weight: 800
            font.family: "Hasklug Nerd Font"
            font.pixelSize: 16
            // Component.onCompleted: {
                // parent.width = powerDisplay.contentWidth
            // }
        }

        Rectangle {
            height: 10
            width: 75
            radius: 50
            color: "#999"

            Rectangle {
                height: parent.height - 4
                width: UPower.displayDevice.percentage * (parent.width - 4)
                radius: 50
                color: (UPower.onBattery ? onBatteryStateColor : "green")
                anchors {
                    verticalCenter: parent.verticalCenter
                    left: parent.left
                    leftMargin: 2
                }
            }
        }
    }

}

import QtQuick
import QtQuick.Layouts
import Quickshell

Rectangle {
    Layout.leftMargin: 20
    anchors {
        verticalCenter: parent.verticalCenter
    }
    color: "#111"
    width: 200
    height: 30
    radius: 50

    Rectangle {
        color: parent.color
        width: parent.width - 15
        height: parent.height - 15
        radius: parent.radius
        clip: true
        anchors {
            verticalCenter: parent.verticalCenter
            horizontalCenter: parent.horizontalCenter
        }

        Text {
            anchors {
                verticalCenter: parent.verticalCenter
            }
            text: niri.focusedWindow?.title ?? ""
            font.family: "Hasklug Nerd Font"
            font.pixelSize: 16
            color: "#FFF"
        }
    }
}

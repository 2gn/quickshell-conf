import QtQuick
import QtQuick.Layouts
import Quickshell

Rectangle {
    radius: 50
    height: 30
    width: 220
    color: "#111"
    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }
    Text {
        id: timeBlock
        anchors {
            verticalCenter: parent.verticalCenter
            horizontalCenter: parent.horizontalCenter
        }
        text: Qt.formatDateTime(clock.date, "hh:mm・dddd, MM/dd")
        color: "#DDD"
        font.family: "Hasklug Nerd Font"
        font.weight: 600
        font.pixelSize: 16
        // Component.onCompleted: {
        //     parent.width = timeBlock.contentWidth
        // }


    }
    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: {
            parent.color = '#333'
        }
        onExited: {
            parent.color = '#111'
        }
    }
}

import Quickshell
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    width: 500
    height: parent.parent.height
    radius: 10
    color: "#111"

    RowLayout {
        anchors.fill: parent
        anchors.margins: 10
        Image {
            Layout.maximumWidth: parent.height
            Layout.maximumHeight: parent.height
            fillMode: Image.PreserveAspectCrop
            source: player.trackArtUrl
        }

        Rectangle {
            height: root.height - 20
            Layout.fillWidth: true
            color: "transparent"
            anchors.verticalCenter: parent.verticalCenter

            ColumnLayout {
                anchors.centerIn: parent
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: player.trackTitle
                    color: "white"
                    font.pixelSize: 15
                }
                Text {
                    anchors.horizontalCenter: parent.horizontalCenter
                    text: player.trackArtist
                    color: "white"
                }
            }
        }
    }




}


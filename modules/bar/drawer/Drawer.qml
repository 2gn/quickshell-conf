import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris
import qs.services

PanelWindow {
    visible: false
    anchors {
        top: parent.top
        left: parent.left
        right: parent.right
        bottom: parent.bottom
    }
    color: "transparent"
    exclusiveZone: 0
    property MprisPlayer player: requestedPlayer ?? Mpris.players.values[0] ?? null

    Rectangle {
        width: 700
        height: 300
        radius: 10
        color: "#222"
        anchors {
            horizontalCenter: parent.horizontalCenter
        }

        Rectangle {
            Layout.leftMargin: 10
            Layout.topMargin: 10

            width: parent.width - 20
            height: parent.height - 20

            color: "transparent"

            anchors {
                horizontalCenter: parent.horizontalCenter
                verticalCenter: parent.verticalCenter
            }

            ColumnLayout {
                spacing: 10
                Rectangle {
                    height: (parent.parent.height - 10) / 2
                    width: parent.parent.width
                    color: "transparent"

                    RowLayout {
                        spacing: 10
                        PlayerController {}
                    }
                }
                Rectangle {
                    height: (parent.parent.height - 10) / 2
                    width: parent.parent.width
                    color: "transparent"
                }
            }
        }
    }
}

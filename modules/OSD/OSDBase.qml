import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import qs.services

PanelWindow {

    required property var value
    property string iconPath
    property string desc 

    anchors.bottom: true
    margins.bottom: screen.height / 10
    exclusiveZone: 0

    implicitWidth: 200
    implicitHeight: 50

    color: "transparent"

    mask: Region {}

    Rectangle {
        anchors.fill: parent
        radius: height / 2
        color: "#111"

        RowLayout {
            anchors {
                fill: parent
                leftMargin: 10
                rightMargin: 15
            }

            Image {
                source: iconPath ?? "/usr/share/icons/breeze-dark/status/24/audio-volume-high-symbolic.svg"
            }

            ColumnLayout {
                RowLayout {
                    Layout.fillWidth: true
                    Text {
                        text: desc
                        color: "white"
                    }
                    Text {
                        text: (value * 100).toFixed(0)
                        color: "white"
                    }
                }
                Rectangle {
                    Layout.fillWidth: true

                    implicitHeight: 4

                    radius: 20

                    color: "#222"


                    Rectangle {
                        anchors {
                            left: parent.left
                            top: parent.top
                            bottom: parent.bottom
                        }

                        implicitWidth: parent.width * (value ?? 0)

                        radius: parent.radius
                    }
                }
            }


        }
    }
}


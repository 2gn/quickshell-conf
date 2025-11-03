import QtQuick
import QtQuick.Layouts
import Quickshell

import "wlogout"


Variants {
    model: Quickshell.screens;
    PanelWindow {
        id: bar
        required property var modelData;
        screen: modelData;
        anchors {
            top: true
            left: true
            right: true
        }
        implicitHeight: 40
        color: "transparent"

        Rectangle {
            anchors.fill: parent
            color: "#222222"
            bottomLeftRadius: 20
            bottomRightRadius: 20
           
            // left
            RowLayout {
                anchors {
                    verticalCenter: parent.verticalCenter
                }

                FocusedWindow {}
            }
            // center
            RowLayout {
                anchors {
                    horizontalCenter: parent.horizontalCenter
                    verticalCenter: parent.verticalCenter
                }
                Loader { active: true; sourceComponent: Media {} }
                Loader { active: true; sourceComponent: Workspaces {} }
                Loader { active: true; sourceComponent: Time {}}
                Loader { active: true; sourceComponent: Power {} }

            }
            // right
            RowLayout {
                anchors {
                    verticalCenter: parent.verticalCenter
                    right: parent.right
                    rightMargin: 25
                }
                spacing: 10
                Loader { active: true; sourceComponent: SystemTray {} }
                Loader { active: true; sourceComponent: WLogoutWidget {} }
            }
        }
    }
}


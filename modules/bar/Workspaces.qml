import QtQuick
import QtQuick.Layouts
import Quickshell

Rectangle {
    anchors.left: parent.left
    color: "#111"
    height: 30
    width: 215
    radius: 50

    Rectangle {
        id: workspaceLayout

        property int activeIndex
        anchors {
            verticalCenter: parent.verticalCenter
            left: parent.left
            right: parent.right
            leftMargin: 10
            rightMargin: 10
        }

        RowLayout {
            anchors {
                verticalCenter: parent.verticalCenter
            }
            spacing: 5

            Repeater {
                model: niri.workspaces

                Rectangle {
                    visible: index < 11
                    width: 20
                    height: 20
                    radius: 10
                    color: model.isActive ? "#333" : "#111"
                    Text {
                        text: index
                        color: model.isActive ? "#FFF" : "#999"
                        font.weight: 600
                        anchors {
                            verticalCenter: parent.verticalCenter
                            horizontalCenter: parent.horizontalCenter
                        }
                    }
                    
                    MouseArea {
                        anchors.fill: parent
                        cursorShape: Qt.PointingHandCursor
                        onClicked: niri.focusWorkspaceById(model.id)
                    }
                }
            }
        }
    }
}

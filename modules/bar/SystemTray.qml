import QtQuick
import QtQuick.Layouts
import Quickshell
// import Quickshell.Bluetooth
import Quickshell.Services.SystemTray
import Quickshell.Widgets

Rectangle {
    property string colorDefault: "#111"
    property string colorOnHover: "#333"
    color: colorDefault
    height: 30
    width: 150
    radius: 50
    property var trayItems: SystemTray.items?.values

    // property var adapter: Bluetooth.adapters.values[0];

    MouseArea {
        width: parent.width
        height: parent.height

        hoverEnabled: true
        onEntered: () => {
            parent.color = colorOnHover
            controlPanel.visible = true
        }
        onExited: () => {
            parent.color = colorDefault
            controlPanel.visible = false
        }
    }

    PanelWindow {
        id: controlPanel

        visible: false
        
        width: 400
        height: 500

        anchors {
            right: parent.right
            top: parent.top
        }

        color: "transparent"

        Rectangle {
            id: controlCenter
            width: parent.width
            height: parent.height
            radius: 10
            color: "#111"
            Rectangle {
                id: controlsWrapper
                Layout.leftMargin: 10
                Layout.topMargin: 10
                width: parent.width - 20
                height: parent.height - 20
                color: "transparent"
                anchors {
                    verticalCenter: parent.verticalCenter
                    horizontalCenter: parent.horizontalCenter
                }
                ColumnLayout {
                    Rectangle {
                        width: controlsWrapper.width
                        height: controlsWrapper.height * 0.3
                        radius: controlCenter.radius
                        color: "#222"
                    }
                }
            }

        }
    }


    RowLayout {
        anchors {
            verticalCenter: parent.verticalCenter
            horizontalCenter: parent.horizontalCenter
        }
        id: wrapper
        Repeater {
            model: trayItems
            IconImage {
                required property int index
                source: trayItems[index].icon ?? null
                implicitSize: 20
            }
        }
    }

    Component.onCompleted: () => {
        parent.width = wrapper.width + 20
    }

    
}

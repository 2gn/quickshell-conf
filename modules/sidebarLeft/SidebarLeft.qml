import Quickshell
import Quickshell
import QtQuick
import Quickshell.Wayland


PanelWindow {
    id: root

    visible: false
    width: 400

    color: "transparent"

    exclusiveZone: 0


    function hide() {
        root.visible = false
    }

    anchors {
        top: true
        left: true
        bottom: true
    }

    Rectangle {
        color: "#222"
        anchors.top: parent.top
        anchors.left: parent.left
        width: parent.width
        height: parent.height
    }

    Keys.onPressed: (event) => {
        if (event.key == Qt.Key_EScape) {
            root.hide();
        }
    }
}

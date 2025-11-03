import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris

import "drawer"

Rectangle {
    color: "#111"
    height: 30
    width: 400
    radius: 50

    id: mprisd

    property MprisPlayer requestedPlayer: null
    property MprisPlayer player: requestedPlayer ?? Mpris.players.values[0] ?? null



    MouseArea {
        width: parent.width        
        height: parent.height        

        onEntered: () => {
            controllerPopup.visible = true;
            parent.color = "#333"
        }
        onExited: () => {
            controllerPopup.visible = false;
            parent.color = "#111"
        }
        hoverEnabled: true
    }



    RowLayout {
        // The content inside wrapper
        id: innerContent

        Rectangle {
            // controller button
            height: 30
            width: 30
            radius: 50
            color: parent.parent.color

            
            Rectangle {
                height: 25
                width: 25
                radius: 50

                color: "#255"
                anchors {
                    verticalCenter: parent.verticalCenter
                    horizontalCenter: parent.horizontalCenter
                }

                Text {
                    anchors {
                        verticalCenter: parent.verticalCenter
                        horizontalCenter: parent.horizontalCenter
                    }
                    color: "#FFF"
                    text: player.isPlaying ? "" : ""
                    font.pixelSize: 10

                }
                MouseArea {
                    anchors.fill: parent
                    onClicked: () => {
                        player.togglePlaying()                            
                    }
                }
            }
        }

        Rectangle {
            RowLayout {
                id: songInfoDisplay
                anchors {
                    verticalCenter: parent.verticalCenter
                    horizontalCenter: parent.horizontalCenter
                }

                width: parent.width
                spacing: 4
                Text {
                    text: mprisd.player?.trackTitle + " - " ?? "Nothing playing"
                    color: "#FFF"
                    font.weight: 500
                    font.family: "Hasklug Nerd Font"
                    font.pixelSize: 16
                }

                Text {
                    text: mprisd.player?.trackArtist ?? "Nothing playing"
                    color: "#FFF"
                    font.weight: 500
                    font.family: "Hasklug Nerd Font"
                    font.pixelSize: 16
                }
            }
            // PanelWindow {
            //     id: controllerPopup
            //     visible: false
            //     anchors {
            //         top: parent.top
            //         left: parent.left
            //         right: parent.right
            //         bottom: parent.bottom
            //     }
            //     color: "transparent"
            //     exclusiveZone: 0

            //     Rectangle {
            //         width: 700
            //         height: 300
            //         radius: 10
            //         color: "#222"
            //         anchors {
            //             horizontalCenter: parent.horizontalCenter
            //         }

            //         Rectangle {
            //             Layout.leftMargin: 10
            //             Layout.topMargin: 10

            //             width: parent.width - 20
            //             height: parent.height - 20

            //             color: "transparent"

            //             anchors {
            //                 horizontalCenter: parent.horizontalCenter
            //                 verticalCenter: parent.verticalCenter
            //             }

            //             ColumnLayout {
            //                 spacing: 10
            //                 Rectangle {
            //                     height: (parent.parent.height - 10) / 2
            //                     width: parent.parent.width
            //                     color: "white"
            //                 }
            //                 Rectangle {
            //                     height: (parent.parent.height - 10) / 2
            //                     width: parent.parent.width
            //                     color: "white"
            //                 }
            //             }
            //         }
            //     }
            // }
            Drawer {
                id: controllerPopup
            }
        }
    }
}

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland

Variants {
	id: root
	property color backgroundColor: "#e60c0c0c"
	property color buttonColor: "#1e1e1e"
	property color buttonHoverColor: "#3700b3"
	property bool visible: false
	default property list<LogoutButton> buttons

	model: Quickshell.screens
	PanelWindow {
		id: w

		property var modelData
		screen: modelData

		visible: root.visible

		exclusionMode: ExclusionMode.Ignore
		WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

		color: "transparent"

		contentItem {
			focus: true
			Keys.onPressed: event => {
				if (event.key == Qt.Key_Escape) root.visible = false;
				else {
					for (let i = 0; i < buttons.length; i++) {
						let button = buttons[i];
						if (event.key == button.keybind) button.exec();
					}
				}
			}
		}

		anchors {
			top: true
			left: true
			bottom: true
			right: true
		}

		Rectangle {
			color: backgroundColor;
			anchors.fill: parent

			MouseArea {
				anchors.fill: parent
				onClicked: () => {
					root.visible = false
				}

				Rectangle {
					id: wrappingRect
					anchors.centerIn: parent
					property int itemSize: 100
					property int marginAround: 15
					width: itemSize * buttons.length + marginAround * 2 * buttons.length
					height: 125
					radius: 30

					RowLayout {
						anchors.centerIn: parent
						anchors.fill: parent

						Repeater {
							model: buttons
							delegate: Rectangle {
								required property LogoutButton modelData;
								Layout.leftMargin: wrappingRect.marginAround;

								// Layout.fillWidth: true
								// Layout.fillHeight: true
								width: wrappingRect.itemSize
								height: wrappingRect.itemSize

								color: ma.containsMouse ? buttonHoverColor : buttonColor
								border.color: "black"
								border.width: ma.containsMouse ? 0 : 1
								radius: parent.parent.radius

								MouseArea {
									id: ma
									anchors.fill: parent
									hoverEnabled: true
									onClicked: modelData.exec()
								}

								// Image {
								// 	id: icon
								// 	anchors.centerIn: parent
								// 	source: `icons/${modelData.icon}.png`
								// 	width: parent.width * 0.25
								// 	height: parent.width * 0.25
								// }

								Text {
									anchors {
										// top: icon.bottom
										topMargin: 20
										horizontalCenter: parent.horizontalCenter
									}

									text: modelData.text
									font.pointSize: 20
									color: "white"
								}
							}
						}
					}
				}

			}
		}
	}
}


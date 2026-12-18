import QtQuick
import Quickshell
import Quickshell.Wayland
import QtQuick.Layouts
import Quickshell.Hyprland
import Quickshell.Io
import QtQuick.Controls

PanelWindow {
	id: bar

	//Theme
	property color colBg: "#55e32d2d"
	property color colFg: "#000000"
	property color colMuted: "#ffffff"
	property color colFull: "#e32d2d"
	property string fontFamily: "JetBrainsMono Nerd Font"
	property int fontSize: 14

	//System Data
	property int cpuUsage: 0
	property int memUsage: 0
  property var lastCpuIdle: 0
  property var lastCpuTotal: 0
	property bool powerMenuOpen: false

	anchors.top: true
	anchors.left: true
	anchors.right: true
	implicitHeight: 30
	color: bar.colBg

	PopupWindow {
			id: calendarPopup
			anchor.window: bar
			anchor.rect.x: clock.x + (clock.width - implicitWidth) / 2
			anchor.rect.y: bar.height
			implicitWidth: 280
			implicitHeight: 280
			visible: clockHover.hovered || calendarHover.hovered
			Rectangle {
					anchors.fill: parent
					color: bar.colFull
					radius: 8
					border.color: bar.colMuted
					border.width: 1
					HoverHandler {
							id: calendarHover
					}
					ColumnLayout {
							anchors.fill: parent
							anchors.margins: 12
							spacing: 8
							Text {
									text: Qt.formatDate(new Date(), "MMMM yyyy")
									color: bar.colFg
									font.pixelSize: 16
									font.bold: true
									Layout.alignment: Qt.AlignHCenter
							}
							DayOfWeekRow {
									locale: Qt.locale("en_US")
									Layout.fillWidth: true
									delegate: Text {
											text: shortName
											color: bar.colMuted
											font.pixelSize: 11
											horizontalAlignment: Text.AlignHCenter
									}
							}
							MonthGrid {
									id: monthGrid
									month: new Date().getMonth()
									year: new Date().getFullYear()
									locale: Qt.locale("en_US")
									Layout.fillWidth: true
									Layout.fillHeight: true
									delegate: Text {
											horizontalAlignment: Text.AlignHCenter
											verticalAlignment: Text.AlignVCenter
											text: model.day
											color: model.month === monthGrid.month
														 ? (model.day === new Date().getDate()
																? bar.colMuted : bar.colFg)
														 : bar.colMuted
											font.pixelSize: 12
											font.bold: model.day === new Date().getDate()
									}
							}
					}
			}
}
PopupWindow {
	id: powerMenu

	anchor.window: bar
	anchor.rect.x: powerButton.mapToItem(
		bar.contentItem, 0, 0
	).x + (powerButton.width - implicitWidth) / 2
	anchor.rect.y: bar.height

	implicitHeight: 160
	implicitWidth: 190

	visible: bar.powerMenuOpen
	
	Rectangle {
		anchors.fill: parent
		color: bar.colFull
		radius: 8
		border.color: bar.colBg
		border.width: 1

		ColumnLayout {
			anchors.fill: parent
			anchors.margins: 10
			spacing: 6

			Repeater {
				model: [
				{name: "Lock", command: ["hyprlock"]},
				{name: "Logout", command: ["hyprctl", "dispatch", "hl.dsp.exit()"]},
				{name: "Reboot", command: ["systemctl", "reboot"]},
				{name: "Shutdown", command: ["systemctl", "poweroff"]},
					]
				delegate: Rectangle {
					Layout.fillWidth: true
					Layout.fillHeight: true

					radius: 5
					color: buttonHover.hovered
						? bar.colMuted
						: "transparent"

					Text {
						anchors.centerIn: parent
						text: modelData.name
						color: bar.colFg
						font.pixelSize: 14
					}
					HoverHandler {
						id:buttonHover
					}
					MouseArea {
						anchors.fill: parent

						onClicked: {
							bar.powerMenuOpen = false
							Quickshell.execDetached(modelData.command)
						}
					}
					
				}
			}
		}
	}
	
}
	RowLayout {
			anchors.fill: parent
			anchors.margins: 8

			//Workspaces
			Repeater {
					model: 5

					Text {
							property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)
							property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
							text: index + 1
							color: isActive ? bar.colFull : (ws ? bar.colMuted : bar.colMuted)
							font { pixelSize: 14; bold: true }

							MouseArea {
									anchors.fill: parent
									onClicked: {
										Hyprland.dispatch(
											"hl.dsp.focus({ workspace = \"" + (index + 1) + "\" })"
										)}
									}
					}
			}

			Item { Layout.fillWidth: true }
	
			// Clock
			Text {
				id: clock
				color: bar.colFull
				font { family: bar.fontFamily; pixelSize: bar.fontSize; bold: true }
				text: Qt.formatDateTime(new Date(), "MM/dd HH:mm")
				Timer {
					interval: 1000
					running: true
					repeat: true
					onTriggered: clock.text = Qt.formatDateTime(new Date(), "MM/dd HH:mm")
				}
				HoverHandler {
					id:clockHover
				}
			}
			Item {Layout.fillWidth: true}

	// CPU
        Text {
            text: "CPU: " + cpuUsage + "%"
            color: bar.colFull
            font { family: bar.fontFamily; pixelSize: bar.fontSize; bold: true }
        }

        Rectangle { width: 1; height: 16; color: bar.colBg }

				//Memory
				Text {
            text: "Mem: " + memUsage + "%"
            color: bar.colFull
            font { family: bar.fontFamily; pixelSize: bar.fontSize; bold: true }
        }

        Rectangle { width: 1; height: 16; color: bar.colBg }

				Text {
					id: powerButton

					text: "⏻"
					color: bar.colFull
					font.pixelSize: 18

					MouseArea {
							anchors.fill: parent
							onClicked: powerMenu.visible = !powerMenu.visible
					}
}

}
}

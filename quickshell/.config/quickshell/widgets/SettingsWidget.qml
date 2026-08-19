// SettingsWidget.qml

import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import "../components/"
import "../core/"

BaseWidget {
    id: settingsWidget

    clickable: true
    text: "󰒓"

    onClicked: settingsPopupWindow.visible = !settingsPopupWindow.visible

    PopupWindow {
        id: settingsPopupWindow

        anchor {
            item: settingsWidget
            edges: Edges.Bottom
            gravity: Edges.Bottom
        }

        grabFocus: true

        implicitWidth: 300
        implicitHeight: popupContent.implicitHeight + 50
        color: Theme.primaryColor

        ColumnLayout {
            id: popupContent
            anchors.fill: parent
            anchors.margins: 20
            spacing: 15

            Text {
                text: "Status Bar Settings"
                font: Theme.defaultFont
                color: Theme.secondaryColor
                Layout.alignment: Qt.AlignHCenter
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Media Player"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showMpris
                    onCheckedChanged: Config.showMpris = checked
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Workspaces"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showWorkspaces
                    onCheckedChanged: Config.showWorkspaces = checked
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Title"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showTitle
                    onCheckedChanged: Config.showTitle = checked
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Idle Inhibitor"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showIdleInhib
                    onCheckedChanged: Config.showIdleInhib = checked
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Audio"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showAudio
                    onCheckedChanged: Config.showAudio = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Network"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showNetwork
                    onCheckedChanged: Config.showNetwork = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "CPU"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showCPU
                    onCheckedChanged: Config.showCPU = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "RAM"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showRAM
                    onCheckedChanged: Config.showRAM = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Brightness"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showBrightness
                    onCheckedChanged: Config.showBrightness = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Power Profile"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showPowerProfile
                    onCheckedChanged: Config.showPowerProfile = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Battery"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showBattery
                    onCheckedChanged: Config.showBattery = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Clock"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showClock
                    onCheckedChanged: Config.showClock = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "System Tray"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showSysTray
                    onCheckedChanged: Config.showSysTray = checked
                }
            }
            RowLayout {
                Layout.fillWidth: true
                Text {
                    text: "Power Button"
                    color: Theme.secondaryColor
                    font: Theme.defaultFont
                    Layout.fillWidth: true
                }
                Switch {
                    checked: Config.showPower
                    onCheckedChanged: Config.showPower = checked
                }
            }
        }
    }
}

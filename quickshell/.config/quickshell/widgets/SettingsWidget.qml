// SettingsWidget.qml

import "../components/"
import "../core/"
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Quickshell

BaseWidget {
    id: settingsWidget

    clickable: true
    text: "󰒓"
    onClicked: settingsPopupWindow.visible = !settingsPopupWindow.visible

    PopupWindow {
        id: settingsPopupWindow

        grabFocus: true
        implicitWidth: 300
        implicitHeight: popupContent.implicitHeight + 50
        color: Theme.primaryColor

        anchor {
            item: settingsWidget
            edges: Edges.Bottom
            gravity: Edges.Bottom
        }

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

            Repeater {
                model: [{
                    "label": "Workspaces",
                    "key": "showWorkspaces"
                }, {
                    "label": "Media Player",
                    "key": "showMpris"
                }, {
                    "label": "Title",
                    "key": "showTitle"
                }, {
                    "label": "Idle Inhibitor",
                    "key": "showIdleInhib"
                }, {
                    "label": "Audio",
                    "key": "showAudio"
                }, {
                    "label": "Volume",
                    "key": "showVolume"
                }, {
                    "label": "Network",
                    "key": "showNetwork"
                }, {
                    "label": "CPU",
                    "key": "showCPU"
                }, {
                    "label": "RAM",
                    "key": "showRAM"
                }, {
                    "label": "Brightness",
                    "key": "showBrightness"
                }, {
                    "label": "Power Profile",
                    "key": "showPowerProfile"
                }, {
                    "label": "Battery",
                    "key": "showBattery"
                }, {
                    "label": "Clock",
                    "key": "showClock"
                }, {
                    "label": "System Tray",
                    "key": "showSysTray"
                }, {
                    "label": "Power Button",
                    "key": "showPower"
                }]

                delegate: RowLayout {
                    required property var modelData

                    Layout.fillWidth: true

                    Text {
                        text: modelData.label
                        color: Theme.secondaryColor
                        font: Theme.defaultFont
                        Layout.fillWidth: true
                    }

                    Switch {
                        checked: Config[modelData.key]
                        onCheckedChanged: Config[modelData.key] = checked
                    }

                }

            }

        }

    }

}

// StatusBar.qml

import Quickshell
import QtQuick

import "./core/"
import "./components/"
import "./widgets/"

Scope {

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: statusBarWindow

            DebugBox {
                visible: false
                border.color: "purple"
            }

            required property var modelData

            screen: modelData
            implicitHeight: Theme.statusBarHeight
            color: Theme.statusBarColor

            anchors {
                top: true
                left: true
                right: true
            }

            Row {
                id: statusBarRightRow
                height: parent.height
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: Theme.statusBarMargin
                spacing: Theme.spacing

                IdleInhibitorWidget {
                    window: statusBarWindow
                }
                AudioWidget {
                    showVol: false
                }
                NetworkConnWidget {
                    showNetworkName: false
                    showSignalStrength: false
                }
                CPUStatsWidget {
                    showTemp: false
                }
                RAMUsageWidget {}
                BrightnessWidget {}
                PowerProfileWidget {}
                BatteryWidget {}
                ClockWidget {}
                SystemTrayWidget {
                    parentWindow: statusBarWindow
                }
                PowerWidget {}
            }

            Row {
                id: statusBarMiddleRow
                height: parent.height
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

                TitleWidget {}
            }

            Row {
                id: statusBarLeftRow
                height: parent.height
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: Theme.statusBarMargin
                spacing: Theme.spacing

                WorkspacesWidget {}
                MprisWidget {}
            }
        }
    }
}

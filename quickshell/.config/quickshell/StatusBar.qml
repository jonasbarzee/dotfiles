// StatusBar.qml

import "./components/"
import "./core/"
import "./widgets/"
import QtQuick
import Quickshell

Scope {
    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: statusBarWindow

            required property var modelData

            screen: modelData
            implicitHeight: Theme.statusBarHeight
            color: Theme.statusBarColor

            DebugBox {
                visible: false
                border.color: "purple"
            }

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
                    visible: Config.showIdleInhib
                    window: statusBarWindow
                }

                AudioWidget {
                    visible: Config.showAudio
                    showVol: Config.showVolume
                }

                NetworkConnWidget {
                    visible: Config.showNetwork
                    showNetworkName: false
                    showSignalStrength: false
                }

                CPUStatsWidget {
                    visible: Config.showCPU
                    showTemp: false
                }

                RAMUsageWidget {
                    visible: Config.showRAM
                }

                BrightnessWidget {
                    visible: Config.showBrightness
                }

                PowerProfileWidget {
                    visible: Config.showPowerProfile
                }

                BatteryWidget {
                    visible: Config.showBattery
                }

                ClockWidget {
                    visible: Config.showClock
                }

                SystemTrayWidget {
                    visible: Config.showSysTray
                    parentWindow: statusBarWindow
                }

                SettingsWidget {
                }

                PowerWidget {
                    visible: Config.showPower
                }

            }

            Row {
                id: statusBarMiddleRow

                height: parent.height
                anchors.horizontalCenter: parent.horizontalCenter
                anchors.verticalCenter: parent.verticalCenter

                TitleWidget {
                    visible: Config.showTitle
                }

            }

            Row {
                id: statusBarLeftRow

                height: parent.height
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: Theme.statusBarMargin
                spacing: Theme.spacing

                WorkspacesWidget {
                    visible: Config.showWorkspaces
                }

                MprisWidget {
                    visible: Config.showMpris
                }

            }

        }

    }

}

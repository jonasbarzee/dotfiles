// StatusBar.qml

import Quickshell
import QtQuick

Scope {

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: statusBarWindow

            required property var modelData
            screen: modelData

            anchors {
                top: true
                left: true
                right: true
            }

            implicitHeight: 30

            Row {
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 10

                spacing: 15

                IdleInhibitorWidget {
                    window: statusBarWindow
                }
                MprisWidget {}
                AudioWidget {}
                BluetoothWidget {}
                NetworkConnectionWidget {}
                CPUStatsWidget {}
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
        }
    }
}

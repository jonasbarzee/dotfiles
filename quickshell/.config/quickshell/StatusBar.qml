// StatusBar.qml

import Quickshell
import QtQuick

Scope {

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: statusBarWindow
            required property var modelData
            implicitHeight: 30
            screen: modelData
            color: Qt.color("transparent")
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
                anchors.rightMargin: 0
                spacing: 5

                IdleInhibitorWidget {
                    window: statusBarWindow
                }
                AudioWidget {}
                NetworkConnWidget {}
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
                anchors.leftMargin: 0
                spacing: 10

                WorkspacesWidget {}
                MprisWidget {}
            }
        }
    }
}

// BatteryWidget.qml

import QtQuick
import Quickshell.Services.UPower

Text {
    id: batteryWidget

    font: Theme.defaultFont
    anchors.verticalCenter: parent.verticalCenter

    property bool onBattery: UPower.onBattery
    property real percent: UPower.displayDevice.percentage * 100

    text: {
        function getIcon(onBat: bool): string {
            switch (onBat) {
                case true: return "󱟞";
                case false: return "󱟠";
                default: return "󰂑";
            }
        }

        function roundToWhole(percentage: real): string {
            return Math.trunc(percentage);
        }

        if (!UPower.displayDevice.ready) {
            return  "UPower is not ready."
        }
        return getIcon(batteryWidget.onBattery) + " " + roundToWhole(batteryWidget.percent) + "%"
    }
}

// BatteryWidget.qml

import QtQuick
import Quickshell.Services.UPower

BaseWidget {
    id: batteryWidget
    onClicked: batteryWidget.altView = !batteryWidget.altView
    text: {
        if (!UPower.displayDevice.ready)
            return "UPower is not ready.";

        if (!batteryWidget.altView)
            return batteryWidget.getIcon(batteryWidget.onBattery) + " " + batteryWidget.roundToWhole(batteryWidget.percent) + "%";

        if (batteryWidget.onBattery)
            return batteryWidget.fmtTime(batteryWidget.timeToEmpty) + " to empty";
        if (!batteryWidget.onBattery)
            return batteryWidget.fmtTime(batteryWidget.timeToFull) + " to full";
    }

    property bool altView: false
    property bool onBattery: UPower.onBattery
    property real percent: UPower.displayDevice.percentage * 100
    property real timeToEmpty: UPower.displayDevice.timeToEmpty
    property real timeToFull: UPower.displayDevice.timeToFull

    function getIcon(onBat: bool): string {
        switch (onBat) {
        case true:
            return "󱟞";
        case false:
            return "󱟠";
        default:
            return "󰂑";
        }
    }

    function roundToWhole(percentage: real): string {
        return Math.trunc(percentage);
    }

    function fmtTime(seconds: int): string {
        let hours = Math.floor(seconds / 3600);
        let minutes = Math.floor((seconds % 3600) / 60);
        return hours + "h" + minutes + "min";
    }
}

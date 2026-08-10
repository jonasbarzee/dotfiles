// BatteryWidget.qml

import QtQuick
import Quickshell.Services.UPower

import "../components/"

BaseWidget {
    id: batteryWidget
    property bool altView: false
    property bool onBattery: UPower.onBattery
    property real percent: UPower.displayDevice.percentage * 100
    property real timeToEmpty: UPower.displayDevice.timeToEmpty
    property real timeToFull: UPower.displayDevice.timeToFull

    clickable: true
    onClicked: altView = !altView
    text: {
        if (!UPower.displayDevice.ready)
            return "UPower is not ready.";

        if (!altView)
            return getIcon(onBattery) + " " + roundToWhole(percent) + "%";

        if (onBattery) {
            let timeLeft = fmtTime(timeToEmpty);
            return timeLeft ? timeLeft + " to empty" : "empty";
        }
        if (!onBattery) {
            let timeLeft = fmtTime(timeToFull);
            return timeLeft ? timeLeft + " to full" : "full";
        }
    }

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
        if (seconds === 0)
            return "";

        let hours = Math.floor(seconds / 3600);
        let minutes = Math.floor((seconds % 3600) / 60);
        return hours + "h" + minutes + "min";
    }
}

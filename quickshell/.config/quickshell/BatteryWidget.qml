// BatteryWidget.qml

import QtQuick
import Quickshell.Services.UPower

Text {
    id: batteryWidget
    property int percentage: 0
    property bool charging: false

    anchors.verticalCenter: parent.verticalCenter
    text: {
        if (!UPower.displayDevice.ready) {
            return  "Loading..."
        }
        return Math.round((UPower.displayDevice.percentage * 100)) + "%"
    }
}

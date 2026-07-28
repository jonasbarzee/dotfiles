// BatteryWidget.qml

import QtQuick
import Quickshell.Services.UPower

Text {
    id: batteryWidget

    anchors.verticalCenter: parent.verticalCenter
    text: {
        if (!UPower.displayDevice.ready) {
            return  "UPower is not ready."
        }
        return "BAT: " + (UPower.displayDevice.percentage * 100).toFixed(0) + "%"
    }
}

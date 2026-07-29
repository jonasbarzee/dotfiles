// BluetoothWidget.qml

import QtQuick
import Quickshell.Bluetooth

Text {
    id: bluetoothWidget

    anchors.verticalCenter: parent.verticalCenter

    property BluetoothAdapter defaultBluetoothAdapter: {
        console.log(Bluetooth.defaultAdapter)
        return Bluetooth.defaultAdapter
    }

    property bool bluetoothAdapterEnabled: {
        console.log(defaultBluetoothAdapter.enabled)
        if (defaultBluetoothAdapter.enabled) {
            return true
        } else {
            return false
        }
    }

    property string bluetoothAdapterState: {
        console.log(defaultBluetoothAdapter.state)
        switch (defaultBluetoothAdapter.state) {
            case 1: "Enabled";
            case 2: "Disabling";
            case 3: "Blocked";
            case 4: "Enabling";
            default: "Disabled";
        }
    }

    text: {
        let text = "BLUETOOTH [Enabled: " 
        bluetoothAdapterEnabled ? text += "Yes"  : text += "No"
        text += " State: " + bluetoothAdapterState + "]"
    }
}

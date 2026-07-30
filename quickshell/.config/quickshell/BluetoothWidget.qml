// BluetoothWidget.qml

import QtQuick
import Quickshell.Bluetooth

Text {
    id: bluetoothWidget

    anchors.verticalCenter: parent.verticalCenter

    property BluetoothAdapter defaultBluetoothAdapter: Bluetooth.defaultAdapter 

    property bool bluetoothAdapterEnabled: {
        if (defaultBluetoothAdapter && defaultBluetoothAdapter.enabled) {
            return true
        } else {
            return false
        }
    }

    property string bluetoothAdapterState: {
        if (defaultBluetoothAdapter) {
            switch (defaultBluetoothAdapter.state) {
                case 1: return "Enabled";
                case 2: return "Enabling";
                case 3: return "Blocked";
                case 4: return "Disabling";
                default: return "Disabled";
            }
        }
        return "No bluetooth adapter found..."
    }

    text: {
        if (!bluetoothWidget.defaultBluetoothAdapter) {
            return "No Bluetooth Adapter found...";
        }

        let bluetoothStr = "BLUTTH [";
        let enabledStr = "Adapter: " + (bluetoothWidget.bluetoothAdapterEnabled ? "Enabled" : "Disabled");
        // let stateStr = "State: " + bluetoothWidget.bluetoothAdapterState;
        bluetoothStr += enabledStr + "]";

        return bluetoothStr
    }
}

import QtQuick
import Quickshell.Networking

Text {
    id: networkConnectionWidget

    anchors.verticalCenter: parent.verticalCenter

    font: Theme.defaultFont

    property string connectionStatus: {
        switch (Networking.connectivity) {
        case 1:
            return "Portal";
        case 2:
            return "Limited";
        case 3:
            return "Not Connected";
        case 4:
            return "Connected";
        default:
            return "Unknown";
        }
    }

    property NetworkDevice currentNetworkDevice: {
        if (connectionStatus === "Connected") {
            let devices = Networking.devices.values;
            for (let i = 0; i < devices.length; i++) {
                if (devices[i].connected) {
                    return devices[i];
                }
            }
        }
        return null;
    }

    property Network currentNetwork: {
        if (connectionStatus === "Connected") {
            let networks = currentNetworkDevice.networks.values;
            for (let i = 0; i < networks.length; i++) {
                if (networks[i].connected) {
                    return networks[i];
                }
            }
        }
        return null;
    }
    

    property string currentNetworkName: currentNetwork ? currentNetwork.name : ""; 
    property int signalStrength: {
        if (currentNetwork instanceof WifiNetwork) {
            return currentNetwork.signalStrength * 100
        }
        return -1
    }

    text: {
        let wifi = "󰖩 ";
        let wired = " ";

        function getNetworkString(device: NetworkDevice): string {
            if (device instanceof WifiDevice) {
                return wifi + "%" + signalStrength + "(" + currentNetworkName + ")";
            } else if (device instanceof WiredDevice) {
                return wired;
            } else {
                return wifi;
            }
        };

        if (connectionStatus !== "Connected") {
            return connectionStatus
        }

        return getNetworkString(currentNetworkDevice);
    }
}

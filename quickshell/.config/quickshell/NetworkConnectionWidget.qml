import QtQuick
import Quickshell.Networking

Text {
    id: networkConnectionWidget

    anchors.verticalCenter: parent.verticalCenter

    property string connectionStatus: {
        switch (Networking.connectivity) {
            case 1: return "Portal";
            case 2: return "Limited";
            case 3: return "Not Connected";
            case 4: return "Connected";
            default: return "Unknown";
        }
    }

    property string currentNetworkDeviceType: {
        if (connectionStatus === "Connected") {
            let devices = Networking.devices.values;

            for (let i = 0; i < devices.length; i++) {
                if (devices[i].connected) {
                    switch (devices[i].type) {
                        case 1: return "Wifi";
                        case 2: return "Wired";
                        default: return "Unknown";
                    }
                }
            }
        }
        return "";
    }

    property int currentNetworkDeviceIndex: {
        if (connectionStatus === "Connected") {
            let devices = Networking.devices.values;

            for (let i = 0; i < devices.length; i++) {
                if (devices[i].connected) {
                    return i;
                }
            }
        }
        return -1;
    }

    property string currentNetworkName: {
        let devices = Networking.devices.values
        if (connectionStatus === "Connected" &&
            devices.length > 0 && 
            currentNetworkDeviceIndex != -1) {
            let networks = devices[currentNetworkDeviceIndex].networks.values
            for (let i = 0; i < networks.length; i++) {
                if (networks[i].connected) {
                    return networks[i].name
                }
            }
        }
        return "";
    }
    

    text: {
        if (currentNetworkName !== "") {
            return connectionStatus + " (" + currentNetworkName + ")";
        } else {
            return connectionStatus;
        }
    }
}

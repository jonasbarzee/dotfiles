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

    property string currentNetworkDeviceType: {
        if (connectionStatus === "Connected") {
            let devices = Networking.devices.values;

            for (let i = 0; i < devices.length; i++) {
                if (devices[i].connected) {
                    switch (devices[i].type) {
                    case 1:
                        return "wifi";
                    case 2:
                        return "wired";
                    default:
                        return "unknown";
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
        let devices = Networking.devices.values;
        if (connectionStatus === "Connected" && devices.length > 0 && currentNetworkDeviceIndex != -1) {
            let networks = devices[currentNetworkDeviceIndex].networks.values;
            for (let i = 0; i < networks.length; i++) {
                if (networks[i].connected) {
                    return networks[i].name;
                }
            }
        }
        return "";
    }

    text: {
        let wifi = "󰖩 ";
        let wired = " ";

        function getIcon(deviceType: string): string {
            switch (deviceType) {
            case "wifi":
                return wifi;
            case "wired":
                return wired;
            default:
                return wifi;
            }
        };

        let icon = getIcon(currentNetworkDeviceType);


        if (connectionStatus === "Connected") {
            return icon + "(" + currentNetworkName + ")";
        }
        return connectionStatus
    }
}

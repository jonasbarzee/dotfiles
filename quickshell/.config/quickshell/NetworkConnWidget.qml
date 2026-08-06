// NetworkConnWidget.qml

import QtQuick
import Quickshell.Networking
import Quickshell.Io

BaseWidget {
    id: networkConnWidget
    property string connStatus: {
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

    property Network currentNetwork: {
        for (const device of Networking.devices.values) {
            for (const network of device.networks.values) {
                if (network.connected)
                    return network;
            }
        }
        return null;
    }
    property string currentNetworkName: currentNetwork ? currentNetwork.name : ""
    property NetworkDevice currentNetworkDevice: currentNetwork ? currentNetwork.device : null
    property int signalStrength: {
        if (currentNetwork && currentNetwork.signalStrength !== undefined)
            return Math.round(currentNetwork.signalStrength * 100);
        return -1;
    }
    property bool altView: false
    property string ipAddress: ""

    text: networkConnWidget.connStatus !== "Connected" ? networkConnWidget.connStatus : networkConnWidget.getNetworkString(networkConnWidget.currentNetworkDevice)
    clickable: true
    onClicked: {
        if (networkConnWidget.altView) {
            networkConnWidget.altView = false;
            ipProcess.running = false;
        } else {
            networkConnWidget.altView = true;
            ipProcess.running = true;
        }
    }

    Process {
        id: ipProcess
        command: ["sh", "-c", "ip -j -4 route get 1.1.1.1 | jq -r '.[0].prefsrc'"]

        stdout: SplitParser {
            onRead: data => {
                networkConnWidget.ipAddress = data.trim();
            }
        }
    }

    function getNetworkString(device: NetworkDevice): string {
        let wifi = "󰖩 ";
        let wired = " ";

        if (altView)
            return ipAddress ? "󰩠 " + ipAddress : "󰩠 ...";
        if (!device)
            return wifi;
        if (currentNetwork && currentNetwork.signalStrength !== undefined)
            return wifi + currentNetworkName + "(" + signalStrength + "%" + ")";

        return wired;
    }
}

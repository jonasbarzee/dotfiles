// NetworkConnWidget.qml

import "../components/"
import Quickshell.Io
import Quickshell.Networking

BaseWidget {
    id: networkConnWidget

    required property bool showNetworkName
    required property bool showSignalStrength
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

    function getNetworkString() : string {
        let noInternet = "󰖪";
        let wifi = "󰖩";
        let wired = "";
        if (!currentNetwork)
            return noInternet;

        if (altView)
            return ipAddress ? "󰩠 " + ipAddress : "󰩠 ...";

        let connStr = "";
        if (currentNetwork.signalStrength !== undefined) {
            connStr += wifi;
            if (showSignalStrength)
                connStr += " " + signalStrength + "%";

        } else {
            connStr += wired;
        }
        if (showNetworkName)
            connStr += " " + currentNetworkName;

        return connStr;
    }

    text: getNetworkString(currentNetworkDevice)
    clickable: true
    onClicked: {
        if (altView) {
            altView = false;
            ipProcess.running = false;
        } else {
            altView = true;
            ipProcess.running = true;
        }
    }

    Process {
        id: ipProcess

        command: ["sh", "-c", "ip -j -4 route get 1.1.1.1 | jq -r '.[0].prefsrc'"]

        stdout: SplitParser {
            onRead: (data) => {
                networkConnWidget.ipAddress = data.trim();
            }
        }

    }

}

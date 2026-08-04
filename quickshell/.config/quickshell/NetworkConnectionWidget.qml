// NetworkConnectionWidget.qml

import QtQuick
import Quickshell.Networking
import Quickshell.Io

Rectangle {
    id: networkConnectionWidget
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: networkConnectionWidgetText.implicitWidth + 20
    implicitHeight: networkConnectionWidgetText.implicitHeight + 10
    radius: 5

    property string ipAddress: ""
    property bool altView: false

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

    property Network currentNetwork: {
        if (connectionStatus === "Connected") {
            let devices = Networking.devices.values;
            for (let i = 0; i < devices.length; i++) {
                let networks = devices[i].networks.values;

                for (let j = 0; j < networks.length; j++) {
                    if (networks[j].connected) {
                        return networks[j];
                    }
                }
            }
        }
        return null;
    }

    property string currentNetworkName: currentNetwork ? currentNetwork.name : ""
    property NetworkDevice currentNetworkDevice: currentNetwork ? currentNetwork.device : null
    property string backend: Networking.backend
    property int signalStrength: {
        if (currentNetwork && currentNetwork.signalStrength !== undefined) {
            return Math.round(currentNetwork.signalStrength * 100);
        }
        return -1;
    }

    function getNetworkString(device: NetworkDevice): string {
        let wifi = "󰖩 ";
        let wired = " ";

        if (altView) {
            return ipAddress ? "󰩠 " + ipAddress : "󰩠 ...";
        }

        if (!device) {
            return wifi;
        }

        if (currentNetwork && currentNetwork.signalStrength !== undefined) {
            return wifi + currentNetworkName + "(" + signalStrength + "%" + ")";
        } else {
            return wired;
        }
    }

    Process {
        id: ipProcess
        command: ["sh", "-c", "ip -j -4 route get 1.1.1.1 | jq -r '.[0].prefsrc'"]

        stdout: SplitParser {
            onRead: data => {
                networkConnectionWidget.ipAddress = data.trim();
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            if (networkConnectionWidget.altView) {
                networkConnectionWidget.altView = false;
            } else {
                networkConnectionWidget.altView = true;
                ipProcess.running = true;
            }
        }
    }

    Text {
        id: networkConnectionWidgetText
        font: Theme.defaultFont
        anchors.centerIn: parent

        text: {
            if (networkConnectionWidget.connectionStatus !== "Connected") {
                return networkConnectionWidget.connectionStatus;
            }
            return networkConnectionWidget.getNetworkString(networkConnectionWidget.currentNetworkDevice);
        }
    }
}

import QtQuick
import Quickshell.Networking

Text {
    id: networkConnectionWidget

    anchors.verticalCenter: parent.verticalCenter
    text: {
        let status = Networking.connectivity;
        let statusString = "Connectivity: ";
        if (status == '0') {
            return statusString += "Unknown"
        } else if (status == '1') {
            return statusString += "Portal"
        } else if (status == '2') {
            return statusString += "Limited"
        } else if (status == '3') {
            return statusString += "Not Connected"
        } else if (status == '4') {
            return statusString += "Connected"
        }
    }
}

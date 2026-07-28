// PowerProfileWidget.qml

import QtQuick
import Quickshell.Services.UPower
import Quickshell

Text {
    id: powerProfileWidget

    anchors.verticalCenter: parent.verticalCenter
    
    text: { 
        let strn = "POWER PROFILE: "
        let profile = PowerProfiles.profile.toString()
        if (profile == '0') {
            return strn + "Power Saver"

        } else if (profile == "1") {
            return strn + "Balanced"

        } else if (profile == "2") {
            return strn + "Preformance"
        }
    }
}

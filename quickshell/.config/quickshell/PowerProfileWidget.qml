// PowerProfileWidget.qml

import QtQuick
import Quickshell.Services.UPower
import Quickshell

Text {
    id: powerProfileWidget
    font: Theme.defaultFont
    anchors.verticalCenter: parent.verticalCenter

    property int powerProfile: PowerProfiles.profile
    
    text: { 
        function getIcon(pwrProfile: int): string {
            switch (pwrProfile) {
                case 0: return " ";
                case 1: return " "; // balanced
                case 2: return " "; // preformance
            }
        }

        return getIcon(powerProfileWidget.powerProfile)
    }
}

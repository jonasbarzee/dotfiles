// PowerProfileWidget.qml

import QtQuick
import Quickshell.Services.UPower

BaseWidget {
    id: powerProfileWidget
    text: powerProfileWidget.getIcon(powerProfileWidget.powerProfile)
    clickable: true
    onClicked: {
        powerProfileWidget.powerProfile += 1;

        if (powerProfileWidget.hasPerformanceProfile && powerProfileWidget.powerProfile > 2) {
            powerProfileWidget.powerProfile = 0;
        }
        if (!powerProfileWidget.hasPerformanceProfile && powerProfileWidget.powerProfile > 1) {
            powerProfileWidget.powerProfile = 0;
        }
    }

    property int powerProfile: PowerProfiles.profile
    property bool hasPerformanceProfile: PowerProfiles.hasPerformanceProfile

    function getIcon(pwrProfile: int): string {
        switch (pwrProfile) {
        case 0:
            return ""; // power saver
        case 1:
            return ""; // balanced
        case 2:
            return ""; // preformance
        }
    }
}

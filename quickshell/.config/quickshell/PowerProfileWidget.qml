// PowerProfileWidget.qml

import QtQuick
import Quickshell.Services.UPower

BaseWidget {
    id: powerProfileWidget

    property int powerProfile: PowerProfiles.profile
    property bool hasPerformanceProfile: PowerProfiles.hasPerformanceProfile

    text: getIcon(powerProfile)
    clickable: true
    onClicked: {
        powerProfile += 1;

        if (hasPerformanceProfile && powerProfile > 2) {
            powerProfile = 0;
        }
        if (!hasPerformanceProfile && powerProfile > 1) {
            powerProfile = 0;
        }
    }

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

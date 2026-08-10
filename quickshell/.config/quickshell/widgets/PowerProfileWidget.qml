// PowerProfileWidget.qml

import QtQuick
import Quickshell.Services.UPower

import "../components/"

BaseWidget {
    id: powerProfileWidget

    property int profile: PowerProfiles.profile
    property bool hasPerf: PowerProfiles.hasPerformanceProfile

    text: getIcon(profile)
    clickable: true
    onClicked: hasPerf ? PowerProfiles.profile = (profile + 1) % 3 : PowerProfiles.profile = (profile + 1) % 2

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

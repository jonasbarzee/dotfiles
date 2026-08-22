// PowerProfileWidget.qml

import "../components/"
import Quickshell.Services.UPower

BaseWidget {
    id: powerProfileWidget

    property int profile: PowerProfiles.profile
    property bool hasPerf: PowerProfiles.hasPerformanceProfile

    function getIcon(pwrProfile: int) : string {
        switch (pwrProfile) {
        case 0:
            return ""; // power saver
        case 1:
            return ""; // balanced
        case 2:
            return ""; // preformance
        }
    }

    text: getIcon(profile)
    clickable: true
    onClicked: hasPerf ? PowerProfiles.profile = (profile + 1) % 3 : PowerProfiles.profile = (profile + 1) % 2
}

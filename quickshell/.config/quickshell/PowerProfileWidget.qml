// PowerProfileWidget.qml

import QtQuick
import Quickshell.Services.UPower

Rectangle {
    id: powerProfileWidget
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: powerProfileText.implicitWidth + 20
    implicitHeight: powerProfileText.implicitHeight + 10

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

    MouseArea {
        id: powerProfileMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: {
            powerProfileWidget.powerProfile += 1;

            if (powerProfileWidget.hasPerformanceProfile && powerProfileWidget.powerProfile > 2) {
                powerProfileWidget.powerProfile = 0;
            }
            if (!powerProfileWidget.hasPerformanceProfile && powerProfileWidget.powerProfile > 1) {
                    powerProfileWidget.powerProfile = 0;
            }
        }
    }

    Text {
        id: powerProfileText
        font: Theme.defaultFont
        anchors.centerIn: parent

        text: {
            return powerProfileWidget.getIcon(powerProfileWidget.powerProfile);
        }
    }
}

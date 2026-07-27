pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.SystemTray

ListView {
    id: systemTrayList

    required property var parentWindow

    width: contentWidth
    height: parent.height
    orientation: ListView.Horizontal
    spacing: 8
    model: SystemTray.items

    delegate: MouseArea {
        required property var modelData

        width: height
        height: systemTrayList.height

        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor

        Image {
            anchors.fill: parent
            anchors.margins: 4
            source: parent.modelData.icon
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                modelData.activate();
            } else if (mouse.button === Qt.RightButton) {
                modelData.display(systemTrayList.parentWindow, mouse.x, mouse.y);
            }
        }

        onWheel: wheel => {
            modelData.scroll(wheel.angleDelta.y, false);
        }
    }
}

// SystemTrayWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.SystemTray

ListView {
    id: systemTrayList
    width: contentWidth
    height: parent.height
    orientation: ListView.Horizontal
    anchors.verticalCenter: parent.verticalCenter

    required property var parentWindow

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
            anchors.margins: 6
            source: parent.modelData.icon
            fillMode: Image.PreserveAspectFit
            smooth: true
        }

        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                modelData.activate();
            } else if (mouse.button === Qt.RightButton) {
                // Using width - mouse.x and height - mouse.y so that the popup menu spawns in the correct place
                modelData.display(systemTrayList.parentWindow, systemTrayList.parentWindow.width - mouse.x, systemTrayList.parentWindow.height - mouse.y);
            }
        }

        onWheel: wheel => {
            modelData.scroll(wheel.angleDelta.y, false);
        }
    }
}

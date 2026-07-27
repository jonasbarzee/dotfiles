pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.SystemTray
import QtQuick.Controls

ListView {
    id: systemTrayList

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

        ToolTip.visible: containsMouse
        ToolTip.text: modelData.title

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
                modelData.display(parent, mouse.x, mouse.y);
            }
        }

        onWheel: wheel => {
            modelData.scroll(wheel.angleDelta.y, false);
        }
    }
}

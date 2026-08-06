// SystemTrayWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.SystemTray
import Quickshell

BaseWidget {
    id: systemTrayWidget
    required property PanelWindow parentWindow
    implicitWidth: systemTrayList.width

    ListView {
        id: systemTrayList
        width: contentWidth
        height: parent.height
        orientation: ListView.Horizontal
        anchors.verticalCenter: parent.verticalCenter
        model: SystemTray.items

        delegate: MouseArea {
            required property var modelData

            width: height
            height: systemTrayList.height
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
                    modelData.display(systemTrayWidget.parentWindow, systemTrayWidget.parentWindow.width - mouse.x, systemTrayWidget.parentWindow.height - mouse.y);
                }
            }

            onWheel: wheel => {
                modelData.scroll(wheel.angleDelta.y, false);
            }
        }
    }
}

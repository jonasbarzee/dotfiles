// SystemTrayWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.SystemTray
import Quickshell

Rectangle {
    id: systemTrayWidget
    implicitWidth: systemTrayList.width
    implicitHeight: parent.implicitHeight
    radius: 5
    color: Theme.defaultColor

    required property PanelWindow parentWindow

    ListView {
        id: systemTrayList
        width: contentWidth
        height: parent.height
        orientation: ListView.Horizontal
        anchors.verticalCenter: parent.verticalCenter


        model: SystemTray.items

        delegate: MouseArea {
            width: height
            height: systemTrayList.height
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            cursorShape: Qt.PointingHandCursor

            required property var modelData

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

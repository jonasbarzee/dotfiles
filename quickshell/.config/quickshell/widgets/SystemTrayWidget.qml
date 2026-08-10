// SystemTrayWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.SystemTray
import Quickshell

import "../core/"

Rectangle {
    id: systemTrayWidget
    required property PanelWindow parentWindow

    color: Theme.primaryColor
    radius: Theme.radius

    anchors.verticalCenter: parent.verticalCenter

    implicitWidth: systemTrayList.contentWidth + Theme.systemTrayIconHorizontalMargin
    implicitHeight: Theme.systemTrayHeight

    ListView {
        id: systemTrayList

        anchors.fill: parent
        anchors.leftMargin: Theme.systemTrayIconHorizontalMargin / 2
        anchors.rightMargin: Theme.systemTrayIconHorizontalMargin / 2

        orientation: ListView.Horizontal
        spacing: Theme.systemTrayListSpacing

        model: SystemTray.items

        delegate: MouseArea {
            required property var modelData

            width: height
            height: systemTrayList.height
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            cursorShape: Qt.PointingHandCursor

            Image {
                id: sysTrayIconImage

                source: parent.modelData.icon
                sourceSize.width: width
                sourceSize.height: height

                fillMode: Image.PreserveAspectFit
                smooth: true

                anchors.fill: parent
                anchors.topMargin: Theme.systemTrayIconVerticalMargin / 2
                anchors.bottomMargin: Theme.systemTrayIconVerticalMargin / 2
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

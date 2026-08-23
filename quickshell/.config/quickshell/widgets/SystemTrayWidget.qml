// SystemTrayWidget.qml
// pragma ComponentBehavior: Bound

import "../core/"
import "../components/"
import QtQuick
import Quickshell
import Quickshell.Services.SystemTray

Rectangle {
    id: systemTrayWidget

    required property PanelWindow parentWindow

    color: Theme.primaryColor
    radius: Theme.radius
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: systemTrayList.contentWidth + Theme.systemTrayIconHorizontalMargin
    implicitHeight: Theme.systemTrayHeight

    DebugBox {
        visible: Config.debug
    }

    ListView {
        id: systemTrayList

        anchors.fill: parent
        anchors.leftMargin: Theme.systemTrayIconHorizontalMargin / 2
        anchors.rightMargin: Theme.systemTrayIconHorizontalMargin / 2
        orientation: ListView.Horizontal
        spacing: Theme.systemTrayListSpacing
        model: SystemTray.items

        delegate: Rectangle {
            id: sysTrayItem

            required property var modelData

            width: height
            height: systemTrayList.height
            radius: Theme.radius
            color: sysTrayMouseArea.containsMouse ? Theme.tertiaryColor : "transparent"

            Image {
                id: sysTrayIconImage

                source: sysTrayItem.modelData.icon
                sourceSize.width: width
                sourceSize.height: height
                fillMode: Image.PreserveAspectFit
                smooth: true
                anchors.fill: parent
                anchors.topMargin: Theme.systemTrayIconVerticalMargin / 2
                anchors.bottomMargin: Theme.systemTrayIconVerticalMargin / 2
            }

            MouseArea {
                // Using width - mouse.x and height - mouse.y so that the popup menu spawns in the correct place

                id: sysTrayMouseArea

                anchors.fill: parent
                hoverEnabled: true
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                cursorShape: Qt.PointingHandCursor
                onClicked: (mouse) => {
                    if (mouse.button === Qt.LeftButton)
                    sysTrayItem.modelData.activate();
                    else if (mouse.button === Qt.RightButton)
                    sysTrayItem.modelData.display(systemTrayWidget.parentWindow, systemTrayWidget.parentWindow.width - mouse.x, systemTrayWidget.parentWindow.height - mouse.y);
                }
                onWheel: (wheel) => {
                    sysTrayItem.modelData.scroll(wheel.angleDelta.y, false);
                }
            }

            Behavior on color {
                ColorAnimation {
                    duration: Theme.colorHoverAnimationTime
                }

            }

        }

    }

}

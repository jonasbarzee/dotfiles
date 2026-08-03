// IdleInhibitorWidget.qml

import Quickshell.Wayland
import QtQuick

Rectangle {
    id: idleInhibitorButton

    required property var window

    anchors.verticalCenter: parent.verticalCenter

    implicitWidth: idleInhibitorText.implicitWidth + 20
    implicitHeight: idleInhibitorText.implicitHeight + 10
    radius: 5

    IdleInhibitor {
        id: idleInhibitor
        window: idleInhibitorButton.window
        enabled: false
    }

    Text {
        id: idleInhibitorText

        anchors.centerIn: parent

        font: Theme.defaultFont

        text: idleInhibitor.enabled ? "󰛐 " : "󰛑 "
    }

    MouseArea {
        id: idleInhibitorMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: idleInhibitor.enabled = idleInhibitor.enabled ? false : true
    }
}

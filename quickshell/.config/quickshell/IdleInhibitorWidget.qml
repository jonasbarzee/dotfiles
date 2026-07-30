// IdleInhibitorWidget.qml

import Quickshell.Wayland
import QtQuick

Rectangle {
    id: idleInhibitorButton

    required property var window

    implicitWidth: 110
    implicitHeight: 25
    radius: 5

    IdleInhibitor {
        id: idleInhibitor
        window: idleInhibitorButton.window
        enabled: false
    }

    Text {
        anchors.centerIn: parent

        text: idleInhibitor.enabled ? "IdleInhib Enabled" : "IdleInhib Disabled";  
    }

    MouseArea {
        id: idleInhibitorMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: idleInhibitor.enabled = idleInhibitor.enabled ? false : true
    }
}


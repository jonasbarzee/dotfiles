// IdleInhibitorWidget.qml

import Quickshell.Wayland
import QtQuick

import "../components/"

BaseWidget {
    id: idleInhibitorButton
    required property var window
    clickable: true
    onClicked: idleInhibitor.enabled = idleInhibitor.enabled ? false : true
    text: idleInhibitor.enabled ? "󰛐" : "󰛑"

    IdleInhibitor {
        id: idleInhibitor
        window: idleInhibitorButton.window
        enabled: false
    }
}

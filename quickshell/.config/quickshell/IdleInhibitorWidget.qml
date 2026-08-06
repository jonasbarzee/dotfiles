// IdleInhibitorWidget.qml

import Quickshell.Wayland
import QtQuick

BaseWidget {
    id: idleInhibitorButton
    text: idleInhibitor.enabled ? "󰛐" : "󰛑"
    onClicked: idleInhibitor.enabled = idleInhibitor.enabled ? false : true

    required property var window

    IdleInhibitor {
        id: idleInhibitor
        window: idleInhibitorButton.window
        enabled: false
    }
}

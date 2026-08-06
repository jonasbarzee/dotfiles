// PowerWidget.qml

import QtQuick
import Quickshell.Io

BaseWidget {
    id: powerWidget
    text: "⏻"
    clickable: true
    onClicked: powerWidgetProcess.startDetached()

    Process {
        id: powerWidgetProcess
        command: ["wlogout"]
    }
}

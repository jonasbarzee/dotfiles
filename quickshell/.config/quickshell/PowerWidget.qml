// PowerWidget.qml

import QtQuick
import Quickshell.Io

BaseWidget {
    id: powerWidget
    text: "⏻"
    onClicked: powerWidgetProcess.startDetached()

    Process {
        id: powerWidgetProcess
        command: ["wlogout"]
    }
}

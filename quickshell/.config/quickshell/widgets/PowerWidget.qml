// PowerWidget.qml

import QtQuick
import Quickshell.Io

import "../components/"

BaseWidget {
    id: powerWidget
    text: ""
    clickable: true
    onClicked: powerWidgetProcess.startDetached()

    Process {
        id: powerWidgetProcess
        command: ["wlogout"]
    }
}

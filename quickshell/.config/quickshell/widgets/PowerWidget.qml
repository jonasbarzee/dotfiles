// PowerWidget.qml

import "../components/"
import Quickshell.Io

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

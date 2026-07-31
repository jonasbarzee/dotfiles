// PowerWidget.qml

import QtQuick
import Quickshell.Io

Rectangle {
    id: powerButton

    implicitWidth: 25
    implicitHeight: 25
    radius: 5

    Text {
        font: Theme.defaultFont
        anchors.centerIn: parent
        text: "⏻"
    }
    
    MouseArea {
        id: powerMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: wlogoutProcess.startDetached() 
    }

    Process {
        id: wlogoutProcess
        command: ["wlogout"]
    }
}

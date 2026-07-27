// PowerWidget.qml

import QtQuick
import Quickshell.Io

Rectangle {
    id: powerButton

    implicitWidth: 25
    implicitHeight: 25
    radius: 4

    Text {
        anchors.centerIn: parent
        text: "POWER"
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

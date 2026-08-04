// PowerWidget.qml

import QtQuick
import Quickshell.Io

Rectangle {
    id: powerWidget
    implicitWidth: powerWidgetText.implicitWidth + 20
    implicitHeight: powerWidgetText.implicitHeight + 10
    anchors.verticalCenter: parent.verticalCenter
    radius: 5

    Text {
        id: powerWidgetText
        font: Theme.defaultFont
        anchors.centerIn: parent
        text: "⏻"
    }
    
    MouseArea {
        id: powerWidgetMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: powerWidgetProcess.startDetached() 
    }

    Process {
        id: powerWidgetProcess
        command: ["wlogout"]
    }
}

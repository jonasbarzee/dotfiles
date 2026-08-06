// BaseWidget.qml

import QtQuick
import Quickshell

Rectangle {
    id: root

    property alias text: widgetText.text
    property alias cursorShape: widgetMouseArea.cursorShape
    property alias widgetColor: root.color

    signal clicked

    implicitWidth: widgetText.implicitWidth + 20
    implicitHeight: widgetText.implicitHeight + 10
    radius: 5
    color: Theme.defaultColor

    Text {
        id: widgetText
        font: Theme.defaultFont
        anchors.centerIn: parent
    }

    MouseArea {
        id: widgetMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: root.clicked()
    }
}

// BaseWidget.qml

import QtQuick

Rectangle {
    id: root

    property bool clickable: false
    property alias text: widgetText.text
    property alias cursorShape: widgetMouseArea.cursorShape
    property alias acceptedButtons: widgetMouseArea.acceptedButtons
    property alias widgetColor: root.color

    signal clicked

    implicitWidth: widgetText.implicitWidth + 20
    implicitHeight: widgetText.implicitHeight + 10
    radius: 15
    color: Theme.defaultColor

    Text {
        id: widgetText
        font: Theme.defaultFont
        anchors.centerIn: parent
    }

    MouseArea {
        id: widgetMouseArea
        enabled: root.clickable
        anchors.fill: parent
        cursorShape: if (root.clickable)
            Qt.PointingHandCursor
        acceptedButtons: root.clickable ? Qt.LeftButton : Qt.NoButton
        onClicked: if (root.clickable)
            root.clicked()
    }
}

// BaseWidget.qml

import QtQuick

Rectangle {
    id: root

    property bool clickable: false
    property int maxWidth: -1

    property alias text: widgetText.text
    property alias cursorShape: widgetMouseArea.cursorShape
    property alias widgetColor: root.color

    signal clicked

    implicitWidth: widgetText.implicitWidth + 20
    implicitHeight: widgetText.implicitHeight + 10
    width: maxWidth > 0 ? Math.min(implicitWidth, maxWidth) : implicitWidth

    radius: 15
    color: Theme.defaultColor

    Text {
        id: widgetText
        font: Theme.defaultFont
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 10

        elide: Text.ElideRight
    }

    MouseArea {
        id: widgetMouseArea
        anchors.fill: parent
        enabled: root.clickable
        cursorShape: root.clickable ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: root.clicked()
    }
}

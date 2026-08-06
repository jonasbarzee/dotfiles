// BaseWidget.qml

import QtQuick

Rectangle {
    id: root

    property bool clickable: false
    property int maxWidth: 0

    property alias text: widgetText.text
    property alias cursorShape: widgetMouseArea.cursorShape
    property alias widgetColor: root.color

    signal clicked

    implicitWidth: widgetText.implicitWidth + 20
    implicitHeight: widgetText.implicitHeight + 5
    width: maxWidth ? Math.min(implicitWidth, maxWidth) : implicitWidth

    radius: Theme.radius
    color: Theme.defaultColor

    Text {
        id: widgetText
        font: Theme.defaultFont
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: Theme.widgetTextMargin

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

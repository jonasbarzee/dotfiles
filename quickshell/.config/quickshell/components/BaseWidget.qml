// BaseWidget.qml

import QtQuick

import "../core/"

Rectangle {
    id: root

    DebugBox {
        visible: false
        border.color: "red"
    }

    property bool clickable: false
    property int maxWidth: 0

    property alias text: widgetText.text
    property alias cursorShape: widgetMouseArea.cursorShape
    property alias widgetColor: root.color

    signal clicked

    implicitWidth: widgetText.implicitWidth + Theme.widgetTextHorizontalMargin
    implicitHeight: widgetText.implicitHeight + Theme.widgetTextVerticalMargin
    width: maxWidth ? Math.min(implicitWidth, maxWidth) : implicitWidth

    radius: Theme.radius
    color: Theme.primaryColor
    anchors.verticalCenter: parent.verticalCenter

    Text {
        id: widgetText
        DebugBox {
            visible: false
            border.color: "blue"
        }
        font: Theme.defaultFont
        color: Theme.secondaryColor

        // anchoring so that text eliding works correctly
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.right: parent.right

        anchors.leftMargin: Theme.widgetTextHorizontalMargin / 2
        anchors.rightMargin: Theme.widgetTextHorizontalMargin / 2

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

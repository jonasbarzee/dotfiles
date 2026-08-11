// BaseWidget.qml

import QtQuick

import "../core/"

Rectangle {
    id: root

    property bool clickable: false
    property int maxWidth: 0
    property color baseColor: Theme.primaryColor

    property alias text: widgetText.text
    property alias cursorShape: widgetMouseArea.cursorShape
    property alias widgetColor: root.color

    signal clicked

    implicitWidth: widgetText.implicitWidth + Theme.widgetTextHorizontalMargin
    implicitHeight: widgetText.implicitHeight + Theme.widgetTextVerticalMargin
    width: maxWidth ? Math.min(implicitWidth, maxWidth) : implicitWidth

    anchors.verticalCenter: parent.verticalCenter

    radius: Theme.radius

    color: (clickable && widgetMouseArea.containsMouse) ? Theme.tertiaryColor : baseColor

    Behavior on color {
        ColorAnimation {
            duration: Theme.colorHoverAnimationTime
        }
    }

    Text {
        id: widgetText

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
        hoverEnabled: true

        cursorShape: root.clickable ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: root.clicked()
    }
}

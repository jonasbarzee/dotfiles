// DebugBox

import QtQuick

Rectangle {
    visible: true
    anchors.fill: parent
    color: "transparent"
    border.color: "red"
    border.width: 1

    Text {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        color: parent.border.color
        font.pixelSize: 10
        text: parent.parent.width + "x" + parent.parent.height
    }

}

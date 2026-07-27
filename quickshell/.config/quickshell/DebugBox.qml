import QtQuick

Rectangle {
    anchors.fill: parent
    color: "transparent"
    border.color: "red"
    border.width: 1

    Text {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        color: "red"
        font.pixelSize: 10
        text: parent.parent.width + "x" + parent.parent.height
    }
}

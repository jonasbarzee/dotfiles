// ClockWidget.qml

import QtQuick

Rectangle {
    id: clockWidget
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: clockWidgetText.implicitWidth + 20
    implicitHeight: clockWidgetText.implicitHeight + 10
    radius: 5

    property bool altView: false
    property string fmtStrn: altView ? "ddd MMM d hh:mm AP t yyyy" : "hh:mm AP"

    MouseArea {
        id: clockWidgetMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: clockWidget.altView = clockWidget.altView ? false : true
    }

    Text {
        id: clockWidgetText
        font: Theme.defaultFont
        anchors.centerIn: parent
        text: Qt.formatDateTime(Time.time, clockWidget.fmtStrn)
    }
}

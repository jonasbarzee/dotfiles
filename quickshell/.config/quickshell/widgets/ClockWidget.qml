// ClockWidget.qml

import QtQuick

import "../core/"
import "../components/"

BaseWidget {
    id: clockWidget
    text: Qt.formatDateTime(Time.time, fmtStrn)
    clickable: true
    onClicked: altView = altView ? false : true
    property bool altView: false
    property string fmtStrn: altView ? "ddd MMM dd h:mm AP t yyyy" : "h:mm AP"
}

// ClockWidget.qml

import QtQuick

BaseWidget {
    id: clockWidget
    text: Qt.formatDateTime(Time.time, fmtStrn)
    onClicked: altView = altView ? false : true

    property bool altView: false
    property string fmtStrn: altView ? "ddd MMM d hh:mm AP t yyyy" : "hh:mm AP"
}

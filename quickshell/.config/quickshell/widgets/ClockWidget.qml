// ClockWidget.qml

import "../components/"
import "../core/"

BaseWidget {
    id: clockWidget

    property bool altView: false
    property string fmtStrn: altView ? "ddd MMM dd h:mm AP t yyyy" : "h:mm AP"

    text: Qt.formatDateTime(Time.time, fmtStrn)
    clickable: true
    onClicked: altView = altView ? false : true
}

// Time.qml

// only one instance and is accessible from any scope
pragma Singleton 

import Quickshell
import QtQuick

Singleton {
    id: time

    readonly property string time: {
        Qt.formatDateTime(clock.date, "ddd MMM d hh:mm AP t yyyy")
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
   
}

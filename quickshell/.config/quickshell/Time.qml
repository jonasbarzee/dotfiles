// Time.qml

// only one instance and is accessible from any scope
pragma Singleton 

import Quickshell
import QtQuick

Singleton {
    id: time

    readonly property string time: {
        clock.date
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
   
}

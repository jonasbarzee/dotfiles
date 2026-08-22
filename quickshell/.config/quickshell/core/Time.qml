// Time.qml

import Quickshell
pragma Singleton

Singleton {
    id: time

    readonly property string time: {
        clock.date;
    }

    SystemClock {
        id: clock

        precision: SystemClock.Minutes
    }

}

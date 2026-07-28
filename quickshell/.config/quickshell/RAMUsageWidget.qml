import QtQuick
import Quickshell.Io

Text {
    id: ramUsageWidget
    // in kB
    property int memoryTotal: 0
    property int memoryAvailable: 0
    property int memoryInUse: 0

    anchors.verticalCenter: parent.verticalCenter

    Process {
        id: ramUsageProcess
        running: true

        command: ["sh", "-c", "while true; do cat /proc/meminfo | grep -E 'MemTotal|MemAvailable'; inotifywait -qq -e modify /proc/meminfo; done"]

        stdout: SplitParser {
            onRead: data => {
                let split = data.split(":");
                console.log(split)
                if (split[0] == "MemTotal") {
                    ramUsageWidget.memoryTotal = parseInt(split[1]);
                }
                if (split[0] == "MemAvailable") {
                    ramUsageWidget.memoryAvailable = parseInt(split[1]);
                }
            }
        }
    }
    // converting kB -> Gb
    // example 16250000 kB -> 16.3 Gb
    text: "Total: " + (Math.round((memoryTotal / 100000)) / 10) + " Available: " + (Math.round((memoryAvailable / 100000)) / 10) + " InUse: " + (Math.round((memoryTotal - memoryAvailable) / 100000) / 10)
}

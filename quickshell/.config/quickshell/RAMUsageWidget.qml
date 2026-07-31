import QtQuick
import Quickshell.Io

Text {
    id: ramUsageWidget

    font: Theme.defaultFont

    // in kB
    property int memoryTotal: 0
    property int memoryAvailable: 0
    property int memoryInUse: 0

    anchors.verticalCenter: parent.verticalCenter

    Process {
        id: ramUsageProcess
        running: true

        command: ["sh", "-c", "while true; do awk '/MemTotal/ {print \"T:\"$2} /MemAvailable/ {print \"A:\"$2}' /proc/meminfo; sleep 2; done"]

        stdout: SplitParser {
            onRead: data => {
                let split = data.split(":");

                if (split[0] == "T") {
                    ramUsageWidget.memoryTotal = parseInt(split[1]);
                }
                if (split[0] == "A") {
                    ramUsageWidget.memoryAvailable = parseInt(split[1]);
                }
            }
        }
    }

    // converting kB -> Gb
    // example 16250000 kB -> 16.3 Gb
    text: {
        function toGb(kB: int): real {
            return Math.round((kB / 100000)) / 10;
        }

        let memTotalGb = toGb(memoryTotal);
        let memAvailableGb = toGb(memoryAvailable);
        let memInUseGb = Math.round((memTotalGb - memAvailableGb) * 10) / 10;
        let memInUsePercent = Math.round((memInUseGb / memTotalGb) * 100)

        let memoryStr = " " + memInUsePercent + "%";

        return memoryStr;
    }
}

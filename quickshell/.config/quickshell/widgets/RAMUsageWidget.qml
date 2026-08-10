// RAMUsageWidget.qml

import QtQuick
import Quickshell.Io

import "../components/"

BaseWidget {
    id: ramUsageWidget
    property int memoryTotal: 0  // all in kB
    property int memoryAvailable: 0
    property int memoryInUse: 0
    text: {
        let memInUsePercent = asPercent(memoryTotal, calculateInUse(memoryTotal, memoryAvailable));
        return " " + memInUsePercent + "%";
    }

    Process {
        id: ramUsageProcess
        running: true
        command: ["sh", "-c", "while true; do awk '/MemTotal/ {print \"total:\"$2} /MemAvailable/ {print \"available:\"$2}' /proc/meminfo; sleep 2; done"]
        stdout: SplitParser {
            onRead: data => {
                let split = data.split(":");
                let key = split[0], val = parseInt(split[1]);
                switch (key) {
                case "total":
                    ramUsageWidget.memoryTotal = val;
                case "available":
                    ramUsageWidget.memoryAvailable = val;
                }
            }
        }
    }

    function asGb(kB: int): real {
        return Math.round((kB / 100000)) / 10;
    }

    function asPercent(total: int, used: int): int {
        return Math.round((used / total) * 100);
    }

    function calculateInUse(total: int, available: int): int {
        return total - available;
    }
}

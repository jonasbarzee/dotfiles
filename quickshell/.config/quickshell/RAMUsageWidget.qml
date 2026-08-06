// RAMUsageWidget.qml

import QtQuick
import Quickshell.Io

Rectangle {
    id: ramUsageWidget
    implicitWidth: ramUsageText.implicitWidth + 20
    implicitHeight: parent.implicitHeight
    radius: 5
    color: Theme.defaultColor

    // in kB
    property int memoryTotal: 0
    property int memoryAvailable: 0
    property int memoryInUse: 0

    function asGb(kB: int): real {
        return Math.round((kB / 100000)) / 10;
    }

    function asPercent(total: int, used: int): int {
        return Math.round((used / total) * 100);
    }

    function calculateInUse(total: int, available: int): int {
        return total - available;
    }

    Text {
        id: ramUsageText
        anchors.centerIn: parent
        font: Theme.defaultFont

        text: {
            let memInUsePercent = ramUsageWidget.asPercent(ramUsageWidget.memoryTotal, ramUsageWidget.calculateInUse(ramUsageWidget.memoryTotal, ramUsageWidget.memoryAvailable));
            return " " + memInUsePercent + "%";
        }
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
                // fallthrough
                }
            }
        }
    }
}

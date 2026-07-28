import QtQuick
import Quickshell.Io

Text {
    id: cpuUsageWidget

    property int usage: 0
    property int total_prev: 0
    property int idle_prev: 0

    anchors.verticalCenter: parent.verticalCenter

    Process {
        id: cpuUsageProcess
        running: true

        command: ["sh", "-c", "while true; do awk '/^cpu / {sum=0; for(i=2; i<=NF; i++) sum+=$i; print sum, $5+$6}' /proc/stat; sleep 2; done"]

        stdout: SplitParser {
            onRead: data => {
                let split = data.split(" ");

                if (split.length >= 2) {
                    let currentTotal = parseInt(split[0]);
                    let currentIdle = parseInt(split[1]);

                    if (cpuUsageWidget.total_prev > 0) {
                        let totalDelta = currentTotal - cpuUsageWidget.total_prev;
                        let idleDelta = currentIdle - cpuUsageWidget.idle_prev;

                        if (totalDelta > 0) {
                            cpuUsageWidget.usage = Math.round(100 * (totalDelta - idleDelta) / totalDelta);
                        }
                    }
                    cpuUsageWidget.total_prev = currentTotal;
                    cpuUsageWidget.idle_prev = currentIdle;
                }
            }
        }
    }

    text: "CPU: " + usage + "%"
}

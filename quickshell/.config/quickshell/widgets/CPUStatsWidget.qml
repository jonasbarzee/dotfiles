// CPUStatusWidget.qml

import QtQuick
import Quickshell.Io

import "../components/"

BaseWidget {
    id: cpuStatsWidget
    required property bool showTemp
    property int usage: 0
    property int total_prev: -1
    property int idle_prev: -1
    property int currentTemperature: 0
    text: {
        let cpuStrn = " " + cpuStatsWidget.usage + "%"
        if (showTemp)
            cpuStrn +=  " " + cpuStatsWidget.currentTemperature + "C";

        return cpuStrn
    }

    Process {
        id: cpuTemperatureProcess
        running: true
        command: ["sh", "-c", "SENSOR_DIR=$(grep -l 'coretemp' /sys/class/hwmon/hwmon*/name | head -n 1 | xargs dirname); while true; do cat $SENSOR_DIR/temp1_input; sleep 2; done"]
        stdout: SplitParser {
            onRead: data => {
                let val = parseInt(data.trim());
                if (!isNaN(val)) {
                    cpuStatsWidget.currentTemperature = cpuStatsWidget.fmtTemp(val);
                }
            }
        }
    }

    Process {
        id: cpuUsageProcess
        running: true
        command: ["sh", "-c", "while true; do awk '/^cpu / {sum=0; for(i=2; i<=NF; i++) sum+=$i; print sum, $5+$6}' /proc/stat; sleep 2; done"]
        stdout: SplitParser {
            onRead: data => {
                let split = data.split(" ");
                if (split.length < 2)
                    return;

                let currentTotal = parseInt(split[0]);
                let currentIdle = parseInt(split[1]);

                // if we don't have previous reading we can't set usage yet
                // so we just store this first initial reading
                if (cpuStatsWidget.total_prev == -1) {
                    cpuStatsWidget.total_prev = currentTotal;
                    cpuStatsWidget.idle_prev = currentIdle;
                    return;
                }

                // we have a previous reading, so calcuate deltas and usage
                let totalDelta = currentTotal - cpuStatsWidget.total_prev;
                let idleDelta = currentIdle - cpuStatsWidget.idle_prev;
                cpuStatsWidget.usage = cpuStatsWidget.fmtUsage(totalDelta, idleDelta);
            }
        }
    }

    function fmtTemp(temp: int): int {
        return Math.round(temp / 1000);
    }

    function fmtUsage(totalDelta: int, idleDelta: int): int {
        return Math.round(100 * (totalDelta - idleDelta) / totalDelta);
    }
}

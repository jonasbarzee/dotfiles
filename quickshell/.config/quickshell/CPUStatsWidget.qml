import QtQuick
import Quickshell.Io

Text {
    id: cpuStatsWidget

    property int usage: 0
    property int total_prev: 0
    property int idle_prev: 0

    property int currentTemperature: 0

    font: Theme.defaultFont
    anchors.verticalCenter: parent.verticalCenter

    Process {
        id: cpuTemperatureProcess
        running: true

        command: ["sh", "-c", "SENSOR_DIR=$(grep -l 'coretemp' /sys/class/hwmon/hwmon*/name | head -n 1 | xargs dirname); while true; do cat $SENSOR_DIR/temp1_input; sleep 2; done"]

        stdout: SplitParser {
            onRead: data => {
                let val = parseInt(data.trim());
                if (!isNaN(val)) {
                    cpuStatsWidget.currentTemperature = Math.round(val / 1000);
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

                if (split.length >= 2) {
                    let currentTotal = parseInt(split[0]);
                    let currentIdle = parseInt(split[1]);

                    if (cpuStatsWidget.total_prev > 0) {
                        let totalDelta = currentTotal - cpuStatsWidget.total_prev;
                        let idleDelta = currentIdle - cpuStatsWidget.idle_prev;

                        if (totalDelta > 0) {
                            cpuStatsWidget.usage = Math.round(100 * (totalDelta - idleDelta) / totalDelta);
                        }
                    }
                    cpuStatsWidget.total_prev = currentTotal;
                    cpuStatsWidget.idle_prev = currentIdle;
                }
            }
        }
    }

    text: " " + usage + "% " + "" + currentTemperature + "C"
}

import QtQuick
import Quickshell.Io

Text {
    id: cpuTempWidget
    property int currentTemperature: 0

    anchors.verticalCenter: parent.verticalCenter

    Process {
        id: temperatureProcess
        running: true

        // command: ["sh", "-c", "while true; do cat /sys/class/hwmon/hwmon6/temp1_input; sleep 2; done"]
        command: ["sh", "-c", "SENSOR_DIR=$(grep -l 'coretemp' /sys/class/hwmon/hwmon*/name | head -n 1 | xargs dirname); while true; do cat $SENSOR_DIR/temp1_input; sleep 2; done"]

        stdout: SplitParser {
            onRead: data => {
                let val = parseInt(data.trim());
                if (!isNaN(val)) {
                    cpuTempWidget.currentTemperature = Math.round(val / 1000);
                }
            }
        }
    }
    text: "TEMP: " + currentTemperature + "%"
}

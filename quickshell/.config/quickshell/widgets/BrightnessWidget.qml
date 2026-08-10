import QtQuick
import Quickshell.Io

import "../components/"

BaseWidget {
    id: brightnessWidget
    property int currentBrightness: 0
    text: " " + currentBrightness + "%"

    Process {
        id: brightnessProcess
        running: true
        command: ["sh", "-c", "while true; do brightnessctl -m | awk -F, '{print $4}' | tr -d '%'; inotifywait -qq -e modify /sys/class/backlight/*/brightness; done"]
        stdout: SplitParser {
            onRead: data => {
                let val = parseInt(data.trim());
                if (!isNaN(val)) {
                    brightnessWidget.currentBrightness = val;
                }
            }
        }
    }
}

// AudioWidget.qml

import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire

Rectangle {
    id: audioWidgetButton

    implicitWidth: 100
    implicitHeight: 25
    radius: 5

    DebugBox {}

    MouseArea {
        id: audioWidgetMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: audioWidgetProcess.startDetached();
    }

    Process {
        id: audioWidgetProcess
        command: ["wiremix"]
    }

    Text {
        id: audioWidget
        anchors.centerIn: parent

        font: Theme.defaultFont

        property bool pipewireServerReady: Pipewire.ready
        property PwNode output: Pipewire.defaultAudioSink
        property PwNode input: Pipewire.defaultAudioSource

        PwObjectTracker {
            id: outputTracker
            objects: [audioWidget.output]
        }

        PwObjectTracker {
            id: inputTracker
            objects: [audioWidget.input]
        }

        property PwNodeAudio outputAudio: output ? output.audio : null
        property PwNodeAudio inputAudio: input ? input.audio : null

        text: {
            if (!pipewireServerReady)
                return "Connecting to audio server...";

            let outputVolume = outputAudio ? (outputAudio.muted ? "󰝟 " : "󰖀 " + Math.round(outputAudio.volume * 100) + "%") : "0%";
            let outputDescription = output ? output.description : "No Output";
            let outputStr = outputVolume;

            let inputVolume = inputAudio ? (inputAudio.muted ? "󰍭 " : "󰍬 " + Math.round(inputAudio.volume * 100) + "%") : "0%";
            let inputDescription = input ? input.description : "No input";
            let inputStr = inputVolume;
            let audioStr = [outputStr, inputStr].filter(s => s !== "") .join(" ");

            return audioStr
        }
    }

}


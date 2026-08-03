// AudioWidget.qml

import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire

Rectangle {
    id: audioWidget

    implicitWidth: audioWidgetText.implicitWidth + 20
    implicitHeight: audioWidgetText.implicitHeight + 10
    radius: 5

    anchors.verticalCenter: parent.verticalCenter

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

    MouseArea {
        id: audioWidgetMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: audioWidgetProcess.startDetached()
    }

    Process {
        id: audioWidgetProcess
        command: ["wiremix"]
    }

    Text {
        id: audioWidgetText
        anchors.centerIn: parent

        font: Theme.defaultFont

        text: {
            if (!audioWidget.pipewireServerReady)
                return "Connecting to audio server...";

            let outputVolume = audioWidget.outputAudio ? (audioWidget.outputAudio.muted ? "󰝟 " : "󰖀 " + Math.round(audioWidget.outputAudio.volume * 100) + "%") : "0%";
            let outputDescription = audioWidget.output ? audioWidget.output.description : "No Output";
            let outputStr = outputVolume;

            let inputVolume = audioWidget.inputAudio ? (audioWidget.inputAudio.muted ? "󰍭 " : "󰍬 " + Math.round(audioWidget.inputAudio.volume * 100) + "%") : "0%";
            let inputDescription = audioWidget.input ? audioWidget.input.description : "No input";
            let inputStr = inputVolume;
            let audioStr = [outputStr, inputStr].filter(s => s !== "").join(" ");

            return audioStr;
        }
    }
}

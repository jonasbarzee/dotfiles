// AudioWidget.qml

import QtQuick
import Quickshell.Services.Pipewire

Text {
    id: audioWidget

    font: Theme.defaultFont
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

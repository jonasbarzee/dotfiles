// AudioWidget.qml

import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire

BaseWidget {
    id: audioWidget
    property bool pipewireServerReady: Pipewire.ready
    property PwNode output: Pipewire.defaultAudioSource
    property PwNodeAudio outputAudio: output ? output.audio : null
    property real outputVol: outputAudio ? outputAudio.volume : null
    property bool outputMuted: outputAudio ? outputAudio.muted : null
    property PwNode input: Pipewire.defaultAudioSource
    property PwNodeAudio inputAudio: input ? input.audio : null
    property real inputVol: inputAudio ? inputAudio.volume : null
    property bool inputMuted: inputAudio ? inputAudio.muted : null

    clickable: true
    onClicked: audioWidgetProcess.startDetached()
    text: {
        if (!audioWidget.pipewireServerReady)
            return "Connecting to audio server...";

        let outStr = (!audioWidget.outputMuted) ? "󰖀 " + audioWidget.fmtVol(audioWidget.outputVol) + "%" : "󰝟";
        let inStr = (!audioWidget.inputMuted) ? "󰍬 " + audioWidget.fmtVol(audioWidget.inputVol) + "%" : "󰍭";
        return [outStr, inStr].join(" ");
    }

    Process {
        id: audioWidgetProcess
        command: ["kitty", "-e", "wiremix"]
    }

    PwObjectTracker {
        id: outputTracker
        objects: [audioWidget.output]
    }

    PwObjectTracker {
        id: inputTracker
        objects: [audioWidget.input]
    }

    function fmtVol(vol: real): int {
        return Math.round(vol * 100);
    }
}

// AudioWidget.qml

import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire

import "../components/"

BaseWidget {
    id: audioWidget
    required property bool showVol
    property bool pipewireServerReady: Pipewire.ready
    property PwNode output: Pipewire.defaultAudioSink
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
        if (!pipewireServerReady)
            return "Connecting to audio server...";

        let outStr = (!outputMuted) ? "󰖀" : "󰝟";
        let inStr = (!inputMuted) ? "󰍬" : "󰍭";
        if (showVol && !outputMuted)
            outStr += " " + fmtVol(outputVol) + "%";
        if (showVol && !inputMuted)
            inStr += " " + fmtVol(inputVol) + "%";

        return [outStr, inStr].join(" ");
    }

    PwObjectTracker {
        id: outputTracker
        objects: [audioWidget.output]
    }
    PwObjectTracker {
        id: inputTracker
        objects: [audioWidget.input]
    }

    Process {
        id: audioWidgetProcess
        command: ["kitty", "-e", "wiremix"]
    }

    function fmtVol(vol: real): int {
        return Math.round(vol * 100);
    }
}

// AudioWidget.qml

import QtQuick
import Quickshell.Io
import Quickshell.Services.Pipewire

Rectangle {
    id: audioWidget
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: audioWidgetText.implicitWidth + 20
    implicitHeight: audioWidgetText.implicitHeight + 10
    radius: 5

    property bool pipewireServerReady: Pipewire.ready

    property PwNode output: Pipewire.defaultAudioSink
    property PwNodeAudio outputAudio: output ? output.audio : null
    property real outputVol: if (outputAudio)
        outputAudio.volume
    property bool outputMuted: if (outputAudio)
        outputAudio.muted

    property PwNode input: Pipewire.defaultAudioSource
    property PwNodeAudio inputAudio: input ? input.audio : null
    property real inputVol: if (inputAudio)
        inputAudio.volume
    property bool inputMuted: if (inputAudio)
        inputAudio.muted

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

    MouseArea {
        id: audioWidgetMouseArea
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: audioWidgetProcess.startDetached()
    }

    Process {
        id: audioWidgetProcess
        command: ["kitty", "-e", "wiremix"]
    }

    Text {
        id: audioWidgetText
        anchors.centerIn: parent
        font: Theme.defaultFont
        text: {
            if (!audioWidget.pipewireServerReady)
                return "Connecting to audio server...";

            let outStr = (!audioWidget.outputMuted) ? "󰖀 " + audioWidget.fmtVol(audioWidget.outputVol) + "%" : "󰝟";
            let inStr = (!audioWidget.inputMuted) ? "󰍬 " + audioWidget.fmtVol(audioWidget.inputVol) + "%" : "󰍭";
            return [outStr, inStr].join(" ");
        }
    }
}

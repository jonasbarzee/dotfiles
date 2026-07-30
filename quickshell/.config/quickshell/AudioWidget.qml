// AudioWidget.qml

import QtQuick
import Quickshell.Services.Pipewire
import Quickshell.Services.Mpris

Text {
    id: audioWidget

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

    property var mprisPlayers: Mpris.players.values
    property MprisPlayer currentMprisPlayer: {
        for (let i = 0; i < mprisPlayers.length; i++) {
            if (mprisPlayers[i].isPlaying) {
                return mprisPlayers[i];
            }
        }
        return null;
    }

    property string currentTrack: currentMprisPlayer ? currentMprisPlayer.trackTitle : ""
    property string currentArtist: currentMprisPlayer ? currentMprisPlayer.trackArtist : ""
    property string currentAlbum: currentMprisPlayer ? currentMprisPlayer.trackAlbum : ""

    text: {
        if (!pipewireServerReady)
            return "AUDIO [Connecting to Pipewire...]";

        let outputVolume = audioWidget.outputAudio ? (audioWidget.outputAudio.muted ? "Muted" : Math.round(audioWidget.outputAudio.volume * 100) + "%") : "0%";
        let outputDescription = output ? audioWidget.output.description : "No Output";
        let outputStr = ["Output:", outputDescription, outputVolume].join(" ");

        let inputVolume = audioWidget.inputAudio ? (audioWidget.inputAudio.muted ? "Muted" : Math.round(audioWidget.inputAudio.volume * 100) + "%") : "0%";
        let inputDescription = input ? audioWidget.input.description : "No input";
        let inputStr = ["Input:", inputDescription, inputVolume].join(" ");

        let player = currentMprisPlayer ? "Player: " + currentMprisPlayer.identity : "";

        let audioDesc = audioWidget.currentTrack ? [
            audioWidget.currentTrack || "Unknown Track",
            audioWidget.currentArtist || "Unknown Artist",
            audioWidget.currentAlbum || "Unknown Album"
        ].join(" - ") : "";

        let audioStr = "AUDIO [" + [outputStr, inputStr, player, audioDesc ].filter(s => s !== "") .join(" ") + "]";

        return audioStr
    }
}

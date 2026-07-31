// AudioWidget.qml

import QtQuick
import Quickshell.Services.Pipewire
import Quickshell.Services.Mpris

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
            return "Connecting to audio server...";

        let outputVolume = audioWidget.outputAudio ? (audioWidget.outputAudio.muted ? "󰝟 " : "󰖀 " + Math.round(audioWidget.outputAudio.volume * 100) + "%") : "0%";
        let outputDescription = output ? audioWidget.output.description : "No Output";
        let outputStr = outputVolume;

        let inputVolume = audioWidget.inputAudio ? (audioWidget.inputAudio.muted ? "󰍭 " : "󰍬 " + Math.round(audioWidget.inputAudio.volume * 100) + "%") : "0%";
        let inputDescription = input ? audioWidget.input.description : "No input";
        let inputStr = inputVolume;

        let player = currentMprisPlayer ? currentMprisPlayer.identity : "";

        let track = "󰝚 " + audioWidget.currentTrack;
        let artist = " " + audioWidget.currentArtist;
        let album = "󰀥 " + audioWidget.currentAlbum;
        let audioDesc = [track, artist, album].join(" ");

        let audioStr = [outputStr, inputStr, player, audioDesc].filter(s => s !== "") .join(" ");

        return audioStr
    }
}

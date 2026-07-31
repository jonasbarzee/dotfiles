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

        let outputVolume = outputAudio ? (outputAudio.muted ? "󰝟 " : "󰖀 " + Math.round(outputAudio.volume * 100) + "%") : "0%";
        let outputDescription = output ? output.description : "No Output";
        let outputStr = outputVolume;

        let inputVolume = inputAudio ? (inputAudio.muted ? "󰍭 " : "󰍬 " + Math.round(inputAudio.volume * 100) + "%") : "0%";
        let inputDescription = input ? input.description : "No input";
        let inputStr = inputVolume;

        let player = currentMprisPlayer ? currentMprisPlayer.identity : "";

        let track = currentTrack ? "󰝚 " + currentTrack : "";
        let artist = currentArtist ? " " + currentArtist : "";
        let album = currentAlbum ? "󰀥 " + currentAlbum : "";

        let audioStr = [outputStr, inputStr, player, track, artist, album].filter(s => s !== "") .join(" ");

        return audioStr
    }
}

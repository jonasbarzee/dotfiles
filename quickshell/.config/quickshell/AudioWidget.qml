// AudioWidget.qml

import QtQuick
import Quickshell.Services.Pipewire
import Quickshell.Services.Mpris

Text {
    id: audioWidget

    anchors.verticalCenter: parent.verticalCenter

    property bool pipewireServerReady: Pipewire.ready
    property PwNode currentAudioOutput: Pipewire.defaultAudioSink
    property PwNode currentAudioInput: Pipewire.defaultAudioSource
    property var mprisPlayers: Mpris.players.values
    property MprisPlayer currentMprisPlayer: {
        for (let i = 0; i < mprisPlayers.length; i++) {
            console.log(mprisPlayers[i].isPlaying);
            if (mprisPlayers[i].isPlaying) {
                return mprisPlayers[i];
            }
        }
        return null;
    }
    property string currentTrack: {
        currentMprisPlayer ? currentMprisPlayer.trackTitle : "";
    }
    property string currentArtist: {
        currentMprisPlayer ? currentMprisPlayer.trackArtist : "";
    }
    property string currentAlbum: {
        currentMprisPlayer ? currentMprisPlayer.trackAlbum : "";
    }

    text: {
        let audioString = "AUDIO [";
        let output = "Output: " + currentAudioOutput.description;
        let input = "Input: " + currentAudioInput.description;
        let player = currentMprisPlayer ? "Player: " + currentMprisPlayer.identity : "";

        let description = audioWidget.currentTrack ? description = [audioWidget.currentTrack || "Unknown Track", audioWidget.currentArtist || "Unknown Artist", audioWidget.currentAlbum || "Unknown Album"].join(" - ") : "";

        audioString += [output, input, player, description].join(" ") + "]";
    }
}

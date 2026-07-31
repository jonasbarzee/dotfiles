import Quickshell.Services.Mpris
import QtQuick

Text {
    id: mprisWidget

    font: Theme.defaultFont
    anchors.verticalCenter: parent.verticalCenter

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
        let player = currentMprisPlayer ? currentMprisPlayer.identity : "";

        let track = currentTrack ? "󰝚 " + currentTrack : "";
        let artist = currentArtist ? " " + currentArtist : "";
        let album = currentAlbum ? "󰀥 " + currentAlbum : "";

        if (!player) {
            return "";
        }
        return [player, track, artist, album].filter(s => s !== "").join(" ");
    }
}

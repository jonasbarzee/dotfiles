// MprisWidget.qml

import "../components/"
import "../core/"
import Quickshell.Services.Mpris

BaseWidget {
    id: mprisWidget

    property MprisPlayer currentPlayer: {
        let players = Mpris.players.values;
        let playing = players.find((player) => {
            return player.isPlaying && player.trackTitle;
        });
        if (playing)
            return playing;

        let paused = players.find((player) => {
            return !player.isPlaying && player.trackTitle;
        });
        if (paused)
            return paused;

        return null;
    }
    property string currentPlayerIdentity: currentPlayer ? currentPlayer.identity : ""
    property string currentTrack: currentPlayer ? currentPlayer.trackTitle : ""
    property string currentArtist: currentPlayer ? currentPlayer.trackArtist : ""
    property string currentAlbum: currentPlayer ? currentPlayer.trackAlbum : ""

    visible: text !== ""
    maxWidth: Theme.mprisWidgetMaxWidth
    clickable: true
    onClicked: {
        if (currentPlayer.canControl && currentPlayer.canPlay && currentPlayer.canPause)
            currentPlayer.togglePlaying();

    }
    text: {
        if (!currentPlayer)
            return "󰝚";

        let playing = currentPlayer.isPlaying ? "" : "";
        let player = currentPlayerIdentity ? currentPlayerIdentity : "";
        let track = currentTrack ? "󰝚 " + currentTrack : "";
        let artist = currentArtist ? " " + currentArtist : "";
        let album = currentAlbum ? "󰀥 " + currentAlbum : "";
        return [playing, player, track, artist, album].filter((s) => {
            return s !== "";
        }).join(" ");
    }
}

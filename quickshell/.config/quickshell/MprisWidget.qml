// MprisWidget.qml

import Quickshell.Services.Mpris
import QtQuick

BaseWidget {
    id: mprisWidget
    property MprisPlayer currentPlayer: {
        let players = Mpris.players.values;
        let playing = players.find(player => player.isPlaying && player.trackTitle);
        if (playing)
            return playing;
        let paused = players.find(player => !player.isPlaying && player.trackTitle);
        if (paused)
            return paused;
        return null;
    }
    property string currentPlayerIdentity: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.identity : ""
    property string currentTrack: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.trackTitle : ""
    property string currentArtist: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.trackArtist : ""
    property string currentAlbum: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.trackAlbum : ""

    visible: text !== ""
    onClicked: {
        if (mprisWidget.currentPlayer.canControl && mprisWidget.currentPlayer.canPlay && mprisWidget.currentPlayer.canPause)
            mprisWidget.currentPlayer.togglePlaying();
    }
    text: {
        if (!mprisWidget.currentPlayer)
            return "";

        let playing = mprisWidget.currentPlayer.isPlaying ? "" : "";
        let player = mprisWidget.currentPlayerIdentity ? mprisWidget.currentPlayerIdentity : "";
        let track = mprisWidget.currentTrack ? "󰝚 " + mprisWidget.currentTrack : "";
        let artist = mprisWidget.currentArtist ? " " + mprisWidget.currentArtist : "";
        let album = mprisWidget.currentAlbum ? "󰀥 " + mprisWidget.currentAlbum : "";

        return [playing, player, track, artist, album].filter(s => s !== "").join(" ");
    }
}

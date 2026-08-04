// MprisWidget.qml

import Quickshell.Services.Mpris
import QtQuick

Rectangle {
    id: mprisWidget
    anchors.verticalCenter: parent.verticalCenter
    implicitWidth: mprisWidgetText.implicitWidth + 20
    implicitHeight: mprisWidgetText.implicitHeight + 10
    radius: 5
    visible: mprisWidgetText.text !== ""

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

    MouseArea {
        id: mprisWidgetMouseArea
        anchors.fill: parent
        cursorShape: (mprisWidget.currentPlayer && mprisWidget.currentPlayer.canControl) ? Qt.PointingHandCursor : Qt.ArrowCursor
        onClicked: {
            if (mprisWidget.currentPlayer.canControl && mprisWidget.currentPlayer.canPlay && mprisWidget.currentPlayer.canPause)
                mprisWidget.currentPlayer.togglePlaying();
        }
    }

    Text {
        id: mprisWidgetText
        font: Theme.defaultFont
        anchors.centerIn: parent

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
}

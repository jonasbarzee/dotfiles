import Quickshell.Services.Mpris
import QtQuick

Rectangle {
    id: mprisWidget

    implicitWidth: 500
    implicitHeight: 25
    radius: 5

    property var mprisPlayers: Mpris.players.values
    property MprisPlayer currentPlayer: {
        for (let i = 0; i < mprisPlayers.length; i++) {
            if (mprisPlayers[i].isPlaying) {
                return mprisPlayers[i];
            }
        }
        return currentPlayer;
    }

    DebugBox {}

    MouseArea {
        id: mprisWidgetMouseArea
        anchors.fill: parent
        cursorShape: mprisWidget.currentPlayer.canControl ? Qt.PointingHandCursor : Qt.ArrowCursor

        onClicked: {
            if (mprisWidget.currentPlayer.canControl && mprisWidget.currentPlayer.canPlay && mprisWidget.currentPlayer.canPause) {
                mprisWidget.currentPlayer.togglePlaying()
            }
        }
    }

    Text {
        id: mprisWidgetText

        font: Theme.defaultFont
        anchors.centerIn: parent

        property string currentTrack: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.trackTitle : ""
        property string currentArtist: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.trackArtist : ""
        property string currentAlbum: mprisWidget.currentPlayer ? mprisWidget.currentPlayer.trackAlbum : ""

        text: {
            let player = mprisWidget.currentPlayer ? mprisWidget.currentPlayer.identity : "";

            let track = currentTrack ? "󰝚 " + currentTrack : "";
            let artist = currentArtist ? " " + currentArtist : "";
            let album = currentAlbum ? "󰀥 " + currentAlbum : "";

            if (!player) {
                return "";
            }
            return [player, track, artist, album].filter(s => s !== "").join(" ");
        }
    }
}

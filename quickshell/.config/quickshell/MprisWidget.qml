// MprisWidget.qml

import Quickshell.Services.Mpris
import QtQuick

Rectangle {
    id: mprisWidget

    implicitWidth: mprisWidgetText.implicitWidth + 20
    implicitHeight: mprisWidgetText.implicitHeight + 10
    radius: 5

    anchors.verticalCenter: parent.verticalCenter

    visible: mprisWidgetText.text !== ""

    property var mprisPlayers: Mpris.players.values

    property MprisPlayer currentPlayer: {
        for (let i = 0; i < mprisPlayers.length; i++) {
            if (mprisPlayers[i].isPlaying) {
                return mprisPlayers[i];
            }
        }
        return null;
    }

    MouseArea {
        id: mprisWidgetMouseArea
        anchors.fill: parent
        cursorShape: (mprisWidget.currentPlayer && mprisWidget.currentPlayer.canControl) ? Qt.PointingHandCursor : Qt.ArrowCursor

        onClicked: {
            if (mprisWidget.currentPlayer.canControl && mprisWidget.currentPlayer.canPlay && mprisWidget.currentPlayer.canPause) {
                mprisWidget.currentPlayer.togglePlaying();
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

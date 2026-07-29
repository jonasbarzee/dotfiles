// AudioWidget.qml

import QtQuick
import Quickshell.Services.Pipewire

Text {
    id: audioWidget

    anchors.verticalCenter: parent.verticalCenter

    property bool pipewireServerReady: Pipewire.ready
    property PwNode currentAudioOutput: Pipewire.defaultAudioSink
    property PwNode currentAudioInput: Pipewire.defaultAudioSource


    text: "AUDIO [Output: " + currentAudioOutput.description + " Input: " + currentAudioInput.description + "]"
}

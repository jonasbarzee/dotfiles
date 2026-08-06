// Theme.qml

pragma Singleton
import QtQuick

QtObject {
    readonly property font defaultFont: Qt.font({
        family: "JetBrainsMono Nerd Font",
        pixelSize: 15,
    })
    readonly property color defaultColor: Qt.color("orange")
}

// Theme.qml

pragma Singleton
import QtQuick

QtObject {
    readonly property font defaultFont: Qt.font({
        family: "JetBrainsMono Nerd Font",
        pixelSize: 15,
    })
    readonly property color defaultColor: Qt.color("orange")
    readonly property int radius: 15
    readonly property int spacing: 5
    readonly property int statusBarMargin: 0
    readonly property int widgetTextMargin: 10
}

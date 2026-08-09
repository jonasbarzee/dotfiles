// Theme.qml

pragma Singleton
import QtQuick

QtObject {
    readonly property font defaultFont: Qt.font({
        family: "JetBrainsMono Nerd Font",
        pixelSize: 15
    })
    readonly property color statusBarColor: Qt.color("orange")
    readonly property color primaryColor: Qt.color("black")
    readonly property color secondaryColor: Qt.color("white")
    readonly property int radius: 5
    readonly property int spacing: 5
    readonly property int statusBarMargin: 5
    readonly property int statusBarHeight: 30
    readonly property int widgetTextHorizontalMargin: 10
    readonly property int widgetTextVerticalMargin: 0
}

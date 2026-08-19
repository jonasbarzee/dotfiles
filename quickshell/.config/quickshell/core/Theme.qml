// Theme.qml

pragma Singleton
import QtQuick

QtObject {
    readonly property font defaultFont: Qt.font({
        family: "JetBrainsMono Nerd Font",
        pixelSize: 15
    })
    readonly property color statusBarColor: Qt.color("transparent")
    readonly property color primaryColor: Qt.color("black")
    readonly property color secondaryColor: Qt.color("white")
    readonly property color tertiaryColor: Qt.color("coral")

    readonly property color workspacesActiveColor: Qt.color("coral")
    readonly property color workspacesUrgentColor: Qt.color("red")

    readonly property int radius: 5
    readonly property int spacing: Config.statusBarSpacing

    readonly property int statusBarMargin: 5
    readonly property int statusBarHeight: Config.statusBarHeight

    readonly property int widgetTextHorizontalMargin: 10
    readonly property int widgetTextVerticalMargin: 0

    readonly property int systemTrayHeight: 20
    readonly property int systemTrayIconHorizontalMargin: 10
    readonly property int systemTrayIconVerticalMargin: 3
    readonly property int systemTrayListSpacing: 5

    readonly property int mprisWidgetMaxWidth: 300
    readonly property int titleWidgetMaxWidth: 300 

    readonly property int colorHoverAnimationTime: 150
}

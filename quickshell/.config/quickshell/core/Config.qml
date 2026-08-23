// Config.qml

import QtQuick
pragma Singleton

QtObject {
    property bool debug: false
    property bool showMpris: true
    property bool showWorkspaces: true
    property bool showTitle: true
    property bool showIdleInhib: true
    property bool showAudio: true
    property bool showVolume: true
    property bool showNetwork: true
    property bool showCPU: true
    property bool showRAM: true
    property bool showBrightness: true
    property bool showPowerProfile: true
    property bool showBattery: true
    property bool showClock: true
    property bool showSysTray: true
    property bool showPower: true
    property int statusBarSpacing: 5
    property int statusBarHeight: 30
    property int widgetWidth: 10
}

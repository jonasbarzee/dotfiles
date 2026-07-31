// ClockWidget.qml

import QtQuick

Text {
    font: Theme.defaultFont
    anchors.verticalCenter: parent.verticalCenter
    text: Time.time
}

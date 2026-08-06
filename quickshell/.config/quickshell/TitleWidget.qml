// TitleWidget.qml

import QtQuick
import Quickshell.Hyprland

BaseWidget {
    id: titleWidget
    property HyprlandToplevel active: Hyprland.activeToplevel
    property string title: active ? active.title : ""
    maxWidth: 200
    text: title
}

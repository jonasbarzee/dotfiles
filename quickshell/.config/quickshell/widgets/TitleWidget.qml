// TitleWidget.qml

import QtQuick
import Quickshell.Hyprland

import "../components/"
import "../core/"

BaseWidget {
    id: titleWidget
    property HyprlandToplevel active: Hyprland.activeToplevel
    property string title: active ? active.title : ""
    maxWidth: Theme.titleWidgetMaxWidth
    text: title
}

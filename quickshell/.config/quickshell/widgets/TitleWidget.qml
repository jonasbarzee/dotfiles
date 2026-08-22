// TitleWidget.qml

import "../components/"
import "../core/"
import Quickshell.Hyprland

BaseWidget {
    id: titleWidget

    property HyprlandToplevel active: Hyprland.activeToplevel
    property string title: active ? active.title : ""

    maxWidth: Theme.titleWidgetMaxWidth
    text: title
}

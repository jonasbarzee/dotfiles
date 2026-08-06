// WorkspacesWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Hyprland

Row {
    id: workspacesWidget
    property string activeSpecialWorkspace: ""
    height: parent.height
    spacing: 0

    // connects to Hyprland and executes the function on the 'event' signal being emitted
    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (event.name === "activespecial")
                workspacesWidget.activeSpecialWorkspace = event.data.split(",")[0];
        }
    }

    Repeater {
        id: workspacesRepeater
        model: Hyprland.workspaces.values

        delegate: BaseWidget {
            required property HyprlandWorkspace modelData
            property string name: {
                if (modelData.name.includes("special"))
                    return modelData.name.split(":")[1][0];
                return modelData.name;
            }

            onClicked: {
                if (!modelData.active)
                    modelData.activate();
            }
            text: {
                let isSpecialActive = (workspacesWidget.activeSpecialWorkspace === modelData.name);
                let workspaceStrn = name;

                if (modelData.active || isSpecialActive)
                    workspaceStrn += "*";
                if (modelData.urgent)
                    workspaceStrn += "!";
                if (modelData.hasFullscreen)
                    workspaceStrn += "F";

                return workspaceStrn;
            }
        }
    }
}

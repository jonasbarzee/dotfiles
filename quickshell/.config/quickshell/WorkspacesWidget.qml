// WorkspacesWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Hyprland

BaseWidget {
    id: workspacesRoot
    implicitWidth: workspacesRow.width

    Row {
        id: workspacesRow
        property string activeSpecialWorkspace: ""
        height: parent.height

        Repeater {
            id: workspacesRepeater
            model: Hyprland.workspaces.values

            delegate: BaseWidget {
                required property HyprlandWorkspace modelData
                property string name: modelData.name.includes("special") ? modelData.name.split(":")[1][0] : modelData.name

                clickable: true
                onClicked: if (!modelData.active)
                    modelData.activate()
                text: {
                    let isSpecialActive = (workspacesRow.activeSpecialWorkspace === modelData.name);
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

        // connects to Hyprland and executes the function on the 'event' signal being emitted
        Connections {
            target: Hyprland
            function onRawEvent(event) {
                if (event.name === "activespecial")
                    workspacesRow.activeSpecialWorkspace = event.data.split(",")[0];
            }
        }
    }
}

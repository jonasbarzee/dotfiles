// WorkspacesWidget.qml

pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Hyprland

import "../core/"
import "../components/"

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
                id: workspaceInstance
                required property HyprlandWorkspace modelData

                property string name: !modelData.name.includes("special") ? modelData.name : modelData.name.split(":")[1][0]
                property bool isSpecialActive: (workspacesRow.activeSpecialWorkspace === modelData.name)

                clickable: true
                onClicked: if (!modelData.active)
                    modelData.activate()
                text: name
                color: {
                    if (modelData.active || isSpecialActive)
                        Theme.workspacesActiveColor;
                    else if (modelData.urgent)
                        Theme.workspacesUrgentColor;
                    else
                        Theme.primaryColor;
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

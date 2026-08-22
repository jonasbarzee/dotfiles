// WorkspacesWidget.qml
// pragma ComponentBehavior: Bound

import "../components/"
import "../core/"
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

            model: Hyprland.workspaces

            delegate: BaseWidget {
                id: workspaceInstance

                required property HyprlandWorkspace modelData
                property string name: {
                    if (!modelData)
                        return "";

                    if (!modelData.name.includes("special"))
                        return modelData.name;

                    return modelData.name.split(":")[1][0];
                }
                property bool isSpecialActive: {
                    if (name != "")
                        return workspacesRow.activeSpecialWorkspace === modelData.name;

                    return false;
                }

                clickable: true
                onClicked: {
                    if (!modelData.active)
                        modelData.activate();

                }
                text: name
                baseColor: {
                    if (name == "")
                        return Theme.primaryColor;

                    if (modelData == Hyprland.focusedWorkspace || isSpecialActive)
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
            function onRawEvent(event) {
                if (event.name === "activespecial")
                    workspacesRow.activeSpecialWorkspace = event.data.split(",")[0];

            }

            target: Hyprland
        }

    }

}

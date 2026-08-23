// shell.qml

pragma ComponentBehavior: Bound

import "./bar/"
import Quickshell

Scope {
    id: root

    Variants {
        id: screensVariant

        model: Quickshell.screens

        StatusBar {
            id: statusBar

            modelData: screensVariant.model
        }
    }
}

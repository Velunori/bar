//@ pragma OmarchyLoadPatch
// Renders the Appearance editor as it appears in the bar's settings panel.
// Used only when VELUNORI_PREVIEW_PATH is set; never touches live settings.
import Quickshell
import QtQuick
import "../lib/kit" as V
ShellRoot {
    FloatingWindow {
        visible: true; color: "transparent"
        implicitWidth: 460; implicitHeight: editor.implicitHeight + 40
        Rectangle {
            id: surface
            anchors.fill: parent; radius: 18; color: "#202026"; border.color: "#48464f"
            V.AppearanceEditor { id: editor; x: 20; y: 20; width: parent.width - 40 }
        }
    }
    Component.onCompleted: editor.reset({style: Quickshell.env("VELUNORI_PREVIEW_STYLE") || "orbit", accent: Quickshell.env("VELUNORI_PREVIEW_ACCENT") || "lavender", motion: true})
    Timer {
        interval: 300; running: true
        onTriggered: surface.grabToImage(function(result) {
            console.log(result.saveToFile(Quickshell.env("VELUNORI_PREVIEW_PATH")) ? "BAR_PREVIEW_SAVED" : "BAR_PREVIEW_FAILED");
            Qt.quit();
        })
    }
    Timer { interval: 8000; running: true; onTriggered: { console.log("BAR_PREVIEW_FAILED: timeout"); Qt.quit(); } }
}

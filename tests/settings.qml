//@ pragma OmarchyLoadPatch
import Quickshell
import QtQuick
import "../components"
import "../lib/kit" as V
ShellRoot {
    property string failure: ""
    property int previews: 0
    function check(value, message) { if (!value) failure += message + "; "; }
    V.AppearanceEditor { id: editor; width: 520; onPreviewRequested: previews++ }
    QtObject {
        id: clickHost
        property var targets: []
        property string lastCommand: ""
        property color urgent: "#c4aff1"
        property var appearance: ({motion: false})
        function registerClickTarget(target) { if (targets.indexOf(target) === -1) targets = targets.concat([target]); }
        function unregisterClickTarget(target) { targets = targets.filter(function(item) { return item !== target; }); }
        function run(command) { lastCommand = command; }
        function showTooltip(target, text) {}
        function hideTooltip(target) {}
    }
    Workspaces { id: workspaceStrip; width: 200; height: 40; bar: clickHost }
    CenterLayout { id: centerStrip; beforeWidth: 50; centerWidth: 140; afterWidth: 150 }
    Timer {
        interval: 100; running: true
        onTriggered: {
            check(centerStrip.implicitWidth === 340, "asymmetric sections reserve only their contents");
            check(centerStrip.beforeX === 0 && centerStrip.centerX === 50 && centerStrip.afterX === 190,
                  "right-side widget leaves no mirrored gap");
            centerStrip.beforeWidth = 150;
            centerStrip.afterWidth = 50;
            check(centerStrip.implicitWidth === 340 && centerStrip.beforeX === 0
                  && centerStrip.centerX === 150 && centerStrip.afterX === 290,
                  "left-side widget leaves no mirrored gap");
            centerStrip.afterWidth = 0;
            check(centerStrip.implicitWidth === 290 && centerStrip.beforeX === 0
                  && centerStrip.afterX === 290, "hidden side releases its space");
            var row = workspaceStrip.children[0];
            check(Math.abs(row.y + row.height / 2 - workspaceStrip.height / 2) < 0.01, "workspace alignment");
            var second = clickHost.targets.filter(function(target) { return target.modelData === 2; })[0];
            check(!!second, "registered workspace 2");
            if (second) second.triggerPress(Qt.LeftButton);
            check(clickHost.lastCommand.indexOf('workspace = "2"') !== -1, "workspace dispatch");
            workspaceStrip.bar = null;
            check(clickHost.targets.length === 0, "unregistered targets");
            editor.reset({style: "island", accent: "mint", motion: false});
            editor.choose("style", "orbit");
            check(editor.draft.style === "orbit" && !editor.draft.motion && previews === 1, "appearance preview");
            editor.reset({style: "island", accent: "pearl", motion: true});
            check(editor.draft.accent === "pearl" && editor.draft.style === "island", "appearance reset");
            console.log(failure ? "SETTINGS_TEST_FAILED: " + failure : "SETTINGS_TEST_PASSED");
            Qt.quit();
        }
    }
}

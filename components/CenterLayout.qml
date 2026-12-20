import QtQuick

// Pack the three sections without mirroring the wider side into empty space.
// The enclosing capsule centers the complete group on the screen.
Item {
    property real beforeWidth: 0
    property real centerWidth: 0
    property real afterWidth: 0
    implicitWidth: beforeWidth + centerWidth + afterWidth
    readonly property real centerX: beforeWidth + (width - implicitWidth) / 2
    readonly property real beforeX: centerX - beforeWidth
    readonly property real afterX: centerX + centerWidth
}

import QtQuick 2.9

Flow {
    anchors.fill: parent
    spacing: 4

    signal clicked(string key)
    signal converted
    signal removed

    property bool canConvert: true
    property bool canBlankSpace: true
    property bool canInputSymbol: true
}

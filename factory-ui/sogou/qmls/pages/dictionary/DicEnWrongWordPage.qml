import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: enWrongWordPage

    property bool canStitch: true
    property alias dicData: enWrongWordItem.dicData
    property alias contentValue: enWrongWordItem.contentValue

    EnWrongWordItem {
        id: enWrongWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

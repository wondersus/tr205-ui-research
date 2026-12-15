import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: enWordPage

    property bool canStitch: true
    property alias dicData: enWordItem.dicData
    property alias contentValue: enWordItem.contentValue

    EnWordItem {
        id: enWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhNameWordPage

    property bool canStitch: true
    property alias dicData: zhNameWordItem.dicData
    property alias contentValue: zhNameWordItem.contentValue

    ZhNameWordItem {
        id: zhNameWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

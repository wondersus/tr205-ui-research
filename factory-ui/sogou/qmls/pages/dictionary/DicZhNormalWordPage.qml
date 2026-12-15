import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhnormalWordPage

    property bool canStitch: true
    property alias dicData: zhnormalWordItem.dicData
    property alias contentValue: zhnormalWordItem.contentValue

    ZhNormalWordItem {
        id: zhnormalWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

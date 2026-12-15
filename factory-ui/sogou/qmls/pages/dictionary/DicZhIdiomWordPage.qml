import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhIdiomWordPage

    property bool canStitch: true
    property alias dicData: zhIdiomWordItem.dicData
    property alias contentValue: zhIdiomWordItem.contentValue

    ZhIdiomWordItem {
        id: zhIdiomWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

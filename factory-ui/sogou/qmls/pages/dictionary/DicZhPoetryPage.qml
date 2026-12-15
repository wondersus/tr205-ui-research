import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhPoetryPage

    property bool canStitch: true
    property alias dicData: zhPoetryItem.dicData
    property alias contentValue: zhPoetryItem.contentValue

    ZhPoetryItem {
        id: zhPoetryItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

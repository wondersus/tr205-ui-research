import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhPoetryWordPage

    property bool canStitch: true
    property alias dicData: zhPoetryWordItem.dicData
    property alias contentValue: zhPoetryWordItem.contentValue

    ZhPoetryWordItem {
        id: zhPoetryWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

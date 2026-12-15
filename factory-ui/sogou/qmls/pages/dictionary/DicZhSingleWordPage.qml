import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhSingnalWordPage

    property bool canStitch: true
    property alias dicData: zhSingnalWordItem.dicData
    property alias contentValue: zhSingnalWordItem.contentValue

    ZhSingleWordItem {
        id: zhSingnalWordItem
        anchors.fill: parent
        enableStitchBtn: canStitch
    }
}

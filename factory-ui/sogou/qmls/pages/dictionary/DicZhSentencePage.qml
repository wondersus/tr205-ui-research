import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: zhSentencePage

    property bool canStitch: true
    property alias dicData: zhSentenceItem.dicData
    property alias contentValue: zhSentenceItem.contentValue

    ZhSentenceItem {
        id: zhSentenceItem
        enableStitchBtn: canStitch
    }
}

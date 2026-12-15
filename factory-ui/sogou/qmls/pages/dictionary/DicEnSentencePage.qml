import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: enSentencePage

    property bool canStitch: true
    property alias dicData: enSentenceItem.dicData
    property alias contentValue: enSentenceItem.contentValue

    EnSentenceItem {
        id: enSentenceItem
        enableStitchBtn: canStitch
    }
}

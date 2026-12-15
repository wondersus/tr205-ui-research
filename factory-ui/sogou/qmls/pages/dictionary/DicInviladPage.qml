import QtQuick 2.9
import QtQuick.Controls 2.2

import "showItems"
import "../../AppUI"
import "../../components"
import "../../settings"
import "../../translator"

AppPage {
    id: dicInvaliadPage

    property bool canStitch: true
    property alias dicData: dicInvaliadItem.dicData
    property alias contentValue: dicInvaliadItem.contentValue

    DicInvalidItem {
        id: dicInvaliadItem
    }
}

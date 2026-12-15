pragma Singleton

import QtQuick 2.9

QtObject {
    property QtObject preventMultipleClickedTimer: null
    property QtObject initDataDelayTimer: null

    property bool isPopupShow: false
}

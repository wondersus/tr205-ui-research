import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

import com.sogou.PingDefine 1.0

AppButton {
    id: favorBtn
    width: 90
    height: 48
    radius: 24

    property bool isCollected: false

    signal clickToCollect();
    signal clickToUncollect();

    Image {
        cache: false
        anchors.centerIn: parent
        source: isCollected ? "qrc:/sogou/images/ic_collect_to_new_words_notebook_filled_blue_24.png" :
                          "qrc:/sogou/images/ic_collect_to_new_words_notebook_blue_24.png"
    }

    backgroundColor: AppTheme.currentTheme.color_cyan_secondary

    MouseArea {
        anchors.fill: parent

        onClicked: {
            if (isCollected) {
                favorBtn.clickToUncollect();
                isCollected = false;
                pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_UNCOLLECT_WORD)
                toast.contentText = qsTr("已取消收藏")
                toast.open();
            } else {
                favorBtn.clickToCollect();
                isCollected = true
                pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_COLLECT_WORD)
                toast.contentText = qsTr("已添加收藏")
                toast.open();
            }
        }
    }

    Component.onDestruction: {
        toast.close();
    }

    Connections {
        target: mainWindow.pageStack

        onStartPushDicPage: {
            if (toast.visible) {
                AppSettings.isPopupShow = false;
                toast.close();
            }
        }
    }

    AppToast {
        id: toast
        autoClose: true
    }
}

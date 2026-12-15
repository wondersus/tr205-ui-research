import QtQuick 2.9
import QtQuick.Controls 2.2

import "../../../AppUI"

import com.sogou.PingDefine 1.0

AppButton {
    id: favorBtn
    width: visible ? 48 : 0
    height: visible ? 48 : 0
    radius: 24
    visible: false

    property string word: ""
    property string phonetic: ""

    Image {
        cache: false
        anchors.centerIn: parent
        source: "qrc:/sogou/images/ic_listen_and_read_yellow_24.png"
    }

    backgroundColor: AppTheme.currentTheme.color_yellow_secondary

    onClicked: {
        pingManager.pingClickEvent(PingDefine.PING_EVENT_DICTIONARY_WORD_DUBBING)
        pageStack.pushSpokenPage(word, phonetic)
    }

    Connections {
        target: offlineSeManager
        enabled: true
        ignoreUnknownSignals: false

        onCheckSeResult: {
            console.log("check se words: " + words + " ret: " + result)
            if (word == words) {
                favorBtn.visible = result;
            }
        }
    }

    Component.onCompleted: {
        if (word != "") {
            console.log("start to check se capability words: " + word)
            offlineSeManager.checkSeCapability(word);
        }
    }
}

import QtQuick 2.9
import QtQuick.Controls 2.2
import com.sogou.PingDefine 1.0

import "./AppUI"
import "./settings"

AppPageStack {
    id: mainView

    signal startPushDicPage

    onCurrentItemChanged: {
        if (currentItem) {
            currentItem.focus = true
        }
    }

    onDepthChanged: {
        console.info("****************StackView****************depth", depth)
        ttsManager.stop()
    }

    // 通用界面
    function pushCommonPage(page) {
        switch (page) {
        case PenSettings.page_user_protocol:
            push("qrc:/sogou/qmls/pages/common/UserProtocalPage.qml")
            break
        case PenSettings.page_privacy_policy:
            push("qrc:/sogou/qmls/pages/common/PrivacyPolicyPage.qml")
            break
        case PenSettings.page_protection_policy:
            push("qrc:/sogou/qmls/pages/common/ProtectionPolicyPage.qml")
            break
        default:
            break
        }
    }

    // 功能界面
    function pushPage(page) {
        switch (page) {
        case PenSettings.page_dictionary_main:
            push("qrc:/sogou/qmls/pages/dictionary/DictionaryMainPage.qml")
            break
        case PenSettings.page_practice_spoken:
            push("qrc:/sogou/qmls/pages/spoken/PracticeSpokenPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_DUBBING_CLICK)
            break
        case PenSettings.page_dialogue_trans:
            push("qrc:/sogou/qmls/pages/translation/DialogueTransPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_TRANS_CLICK)
            break
        case PenSettings.page_new_words_book:
            push("qrc:/sogou/qmls/pages/notebook/NewWordsBookPage.qml")
            break
        case PenSettings.page_record:
            push("qrc:/sogou/qmls/pages/record/RecordPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_RECORD_CLICK)
            break
        case PenSettings.page_history:
            push("qrc:/sogou/qmls/pages/history/HistoryPage.qml")
            break
        case PenSettings.page_sys_settings:
            push("qrc:/sogou/qmls/pages/settings/SysSettingsPage.qml")
            break
        case PenSettings.page_ask_wiki:
            push("qrc:/sogou/qmls/pages/wiki/AskWikiPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_WIKI_CLICK)
            break
        case PenSettings.page_my_achievement:
            push("qrc:/sogou/qmls/pages/spoken/MyAchievementPage.qml")
            pingManager.pingClickEvent(
                        PingDefine.PING_EVENT_DUBBING_MYACHIEVEMENT_CLICK)
            break
        case PenSettings.page_dubbing_difficulty:
            push("qrc:/sogou/qmls/pages/spoken/DubbingDifficultyPage.qml")
            break
        case PenSettings.page_video_list:
            push("qrc:/sogou/qmls/pages/spoken/VideoListPage.qml")
            break
        case PenSettings.page_sentence_list:
            push("qrc:/sogou/qmls/pages/spoken/SentenceListPage.qml")
            break
        case PenSettings.page_english_book:
            push("qrc:/sogou/qmls/pages/notebook/EnglishBookPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_EN_WORDSBOOK_CLICK)
            break
        case PenSettings.page_chinese_book:
            push("qrc:/sogou/qmls/pages/notebook/ChineseBookPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_CN_WORDSBOOK_CLICK)
            break
        case PenSettings.page_record_list:
            push("qrc:/sogou/qmls/pages/record/RecordListPage.qml")
            break
        case PenSettings.page_record_player:
            push("qrc:/sogou/qmls/pages/record/RecordPlayerPage.qml")
            break
        case PenSettings.page_words_dubbing:
            push("qrc:/sogou/qmls/pages/dubbing/DubbingPage.qml")
            break
        case PenSettings.page_score_result:
            push("qrc:/sogou/qmls/pages/spoken/ScoreResultPage.qml")
            break
        case PenSettings.page_export_word:
            push("qrc:/sogou/qmls/pages/notebook/ExportWordPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_EXPORT_CLICK)
            break
        case PenSettings.page_export_word_help:
            push("qrc:/sogou/qmls/pages/notebook/ExportWordHelpPage.qml")
            pingManager.pingClickEvent(PingDefine.PING_EVENT_EXPORT_HELP_CLICK)
            break
        default:
            break
        }
    }

    // 设置子界面
    function pushSettingsPage(page) {
        switch (page) {
        case PenSettings.page_user_info:
            push("qrc:/sogou/qmls/pages/settings/UserInfoPage.qml")
            pingManager.pingClickEvent(
                        PingDefine.PING_EVENT_SETTINGS_ACCOUNT_CLICK)
            break
        case PenSettings.page_wifi_settings:
            push("qrc:/sogou/qmls/pages/settings/WifiSettingsPage.qml")
            break
        case PenSettings.page_bluetooth_settings:
            push("qrc:/sogou/qmls/pages/settings/BluetoothSettingsPage.qml")
            break
        case PenSettings.page_brightness_settings:
            push("qrc:/sogou/qmls/pages/settings/AttributeSettingPage.qml")
            currentItem.type = PenSettings.setting_brightness
            break
        case PenSettings.page_volume_settings:
            push("qrc:/sogou/qmls/pages/settings/VolumeSettingPage.qml")
            break
        case PenSettings.page_auto_voice:
            push("qrc:/sogou/qmls/pages/settings/AttributeSwitchPage.qml")
            currentItem.type = PenSettings.switch_auto_voice
            break
        case PenSettings.page_hand_direction:
            push("qrc:/sogou/qmls/pages/settings/HandDirectionPage.qml")
            break
        case PenSettings.page_fold_line_scan:
            push("qrc:/sogou/qmls/pages/settings/AttributeSwitchPage.qml")
            currentItem.type = PenSettings.switch_fold_line_scan
            break
        case PenSettings.page_about_us:
            push("qrc:/sogou/qmls/pages/settings/AboutUsPage.qml")
            break
        case PenSettings.page_theme_settings:
            push("qrc:/sogou/qmls/pages/settings/AttributeSelectPage.qml")
            currentItem.type = PenSettings.select_theme
            break
        case PenSettings.page_feedback:
            push("qrc:/sogou/qmls/pages/settings/FeedbackPage.qml")
            break
        case PenSettings.page_upgrade_version:
            push("qrc:/sogou/qmls/pages/settings/UpgradeVersionPage.qml")
            break
        case PenSettings.page_auto_close_screen:
            push("qrc:/sogou/qmls/pages/settings/AttributeSelectPage.qml")
            currentItem.type = PenSettings.select_close_screen
            break
        case PenSettings.page_auto_shut_down:
            push("qrc:/sogou/qmls/pages/settings/AttributeSelectPage.qml")
            currentItem.type = PenSettings.select_shun_down
            break
        default:
            break
        }
    }

    // 初始化子界面
    function pushInitPage(page) {
        switch (page) {
        case PenSettings.page_welcome:
            push("qrc:/sogou/qmls/pages/init/WelcomePage.qml",
                 StackView.Immediate)
            break
        case PenSettings.page_wifi_active:
            push("qrc:/sogou/qmls/pages/init/WifiActivePage.qml")
            break
        case PenSettings.page_login:
            push("qrc:/sogou/qmls/pages/init/LoginPage.qml")
            break
        case PenSettings.page_wifi_success:
            push("qrc:/sogou/qmls/pages/init/WifiSuccessPage.qml")
            break
        case PenSettings.page_active_success:
            push("qrc:/sogou/qmls/pages/init/ActiveSuccessPage.qml")
            break
        case PenSettings.page_skip_active:
            push("qrc:/sogou/qmls/pages/init/SkipActivePage.qml")
            break
        case PenSettings.page_terms_of_use:
            push("qrc:/sogou/qmls/pages/init/TermsOfUsePage.qml")
            break
        default:
            break
        }
    }

    // 隐藏的Debug界面
    function pushOtherPage(page) {
        switch (page) {
        case PenSettings.page_debug_hide:
            push("qrc:/sogou/qmls/pages/settings/DebugHidePage.qml")
            break
        case PenSettings.page_photo_album:
            push("qrc:/sogou/qmls/pages/album/PhotoAlbumPage.qml")
            break
        default:
            break
        }
    }

    // 返回主页界面
    function popMainPage() {
        if (depth > 0) {
            pop(null, StackView.Immediate)
            stack.get(stack.depth - 1).x = 0
        }
    }

    // 返回视频列表页
    function popVideoListPage() {
        var curItem = stack.currentItem
        if (curItem.isVideoListPage) {
            return
        }

        var dicMainpage = stack.find(function (item, index) {
            return item.isVideoListPage
        })

        if (dicMainpage === null) {
            return
        }

        stack.pop(dicMainpage)
    }

    function pushDictionaryMainPage() {
        devManager.onCameraLed()

        var page = "qrc:/sogou/qmls/pages/dictionary/DictionaryMainPage.qml"
        stack.push(page, {
                       "autoScan": true
                   }, StackView.Immediate)
        stack.get(stack.depth - 2).x = (0 - stack.width)
    }

    function pushDictionaryPage(title, display, content, canStitch) {
        var page = "qrc:/sogou/qmls/pages/dictionary/DictionaryShowPage.qml"

        var dicData = JSON.parse(content)

        stack.push(page, {
                       "title": title,
                       "dicData": dicData,
                       "contentValue": display,
                       "canStitch": canStitch
                   })
    }

    function pushEnWordDetails(title, dicData, word, type, canStitch) {
        var page = ""

        if (type === "wordGroup") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicEnWordGroup.qml"
        } else if (type === "word") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicEnWordPage.qml"
        } else if (type === "wrongWord") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicEnWrongWordPage.qml"
        } else {
            console.log("push unsupport word details type: " + type)
            return
        }

        stack.push(page, {
                       "title": title,
                       "dicData": dicData,
                       "contentValue": word,
                       "canStitch": canStitch
                   })
    }

    function pushZhWordDetails(title, dicData, word, type, canStitch) {
        var page = ""

        if (type === "singleWord") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicZhSingleWordPage.qml"
        } else if (type === "nameWord") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicZhNameWordPage.qml"
        } else if (type === "idiomWord") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicZhIdiomWordPage.qml"
        } else if (type === "poetryWord") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicZhPoetryWordPage.qml"
        } else if (type === "normalWord") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicZhNormalWordPage.qml"
        } else if (type === "poetry") {
            page = "qrc:/sogou/qmls/pages/dictionary/DicZhPoetryPage.qml"
        } else if (type === "sentence") {

        } else {
            console.log("push unsupport word details type: " + type)
            return
        }

        stack.push(page, {
                       "title": title,
                       "dicData": dicData,
                       "contentValue": word,
                       "canStitch": canStitch
                   })
    }

    function pushSpokenPage(word, phonetic) {
        var page = "qrc:/sogou/qmls/pages/dubbing/DubbingPage.qml"
        stack.push(page, {
                       "word": word,
                       "phonetic": phonetic
                   })
    }

    function stitchSearchWord(word) {
        var curItem = stack.currentItem
        if (curItem.isDicMainPage) {
            curItem.stitchSearchWord(word)
            return
        }

        var dicMainpage = stack.find(function (item, index) {
            return item.isDicMainPage
        })

        if (dicMainpage === null) {
            return
        }

        stack.pop(dicMainpage)
        dicMainpage.stitchSearchWord(word)
    }

    function popToDicMainPage() {
        var curItem = stack.currentItem
        if (curItem.isDicMainPage) {
            return
        }

        var dicMainpage = stack.find(function (item, index) {
            return item.isDicMainPage
        })

        if (dicMainpage === null) {
            return
        }

        stack.pop(dicMainpage, StackView.Immediate)
        stack.get(stack.depth - 1).x = 0
        stack.get(stack.depth - 2).x = (0 - stack.width)
    }

    function popToNewWordsBookPage() {
        var newWordsBookPage = stack.find(function (item, index) {
            return item.isNewWordsBookPage
        })

        if (newWordsBookPage === null) {
            return
        }

        stack.pop(newWordsBookPage, StackView.Immediate)
        stack.get(stack.depth - 1).x = 0
        stack.get(stack.depth - 2).x = (0 - stack.width)
    }
}

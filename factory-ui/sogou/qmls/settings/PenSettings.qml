pragma Singleton

import QtQuick 2.9
import "../"
import "../components"
import "../popups"

QtObject {
    property MainView pageStack: null
    property GlobalPopup globalPopup: null
    property VolumeSlider volumeSlider: null

    // 变量定义
    property bool showVolumeSlider: true
    property bool isSampleMachine: false

    // 常规页定义
    readonly property int page_home: 0
    readonly property int page_welcome: 1
    readonly property int page_wifi_active: 2
    readonly property int page_login: 3
    readonly property int page_privacy_policy: 4
    readonly property int page_user_protocol: 5
    readonly property int page_wifi_success: 6
    readonly property int page_active_success: 7
    readonly property int page_skip_active: 8
    readonly property int page_terms_of_use: 9
    readonly property int page_ask_wiki: 10
    readonly property int page_practice_spoken: 11
    readonly property int page_my_achievement: 12
    readonly property int page_video_list: 13
    readonly property int page_sentence_list: 14
    readonly property int page_dialogue_trans: 15
    readonly property int page_sys_settings: 16
    readonly property int page_wifi_settings: 17
    readonly property int page_bluetooth_settings: 18
    readonly property int page_brightness_settings: 19
    readonly property int page_volume_settings: 20
    readonly property int page_auto_voice: 21
    readonly property int page_hand_direction: 22
    readonly property int page_fold_line_scan: 23
    readonly property int page_upgrade_version: 24
    readonly property int page_about_us: 25
    readonly property int page_user_info: 26
    readonly property int page_theme_settings: 27
    readonly property int page_icons_settings: 28
    readonly property int page_new_words_book: 29
    readonly property int page_english_book: 30
    readonly property int page_chinese_book: 31
    readonly property int page_history: 32
    readonly property int page_record: 33
    readonly property int page_record_list: 34
    readonly property int page_record_player: 35
    readonly property int page_dictionary_main: 36
    readonly property int page_feedback: 37
    readonly property int page_protection_policy: 38
    readonly property int page_words_dubbing: 39
    readonly property int page_dubbing_difficulty: 40
    readonly property int page_auto_close_screen: 41
    readonly property int page_auto_shut_down: 42
    readonly property int page_score_result: 43
    readonly property int page_export_word: 44
    readonly property int page_export_word_help: 45

    readonly property int page_debug_hide: 99
    readonly property int page_photo_album: 100

    // 键盘类型定义
    readonly property int keyboard_number: 1001
    readonly property int keyboard_lower: 1002
    readonly property int keyboard_upper: 1003
    readonly property int keyboard_symbol: 1004

    // 属性开关页定义
    readonly property int switch_auto_voice: 2001
    readonly property int switch_fold_line_scan: 2002

    // 属性设置页定义
    readonly property int setting_volume: 3001
    readonly property int setting_brightness: 3002

    // 属性选择页定义
    readonly property int select_theme: 4001
    readonly property int select_icons: 4002
    readonly property int select_close_screen: 4003
    readonly property int select_shun_down: 4004

    // 配对过的蓝牙设备列表
    property ListModel pariedDevListModel: ListModel {}

    // 其他的蓝牙设备列表
    property ListModel otherDevListModel: ListModel {}

    // 保存过的WIFI列表
    property ListModel savedWifiListModel: ListModel {}

    // 其他的WIFI列表
    property ListModel otherWifiListModel: ListModel {}

    // 全部扫描的WIFI列表
    property ListModel allWifiListModel: ListModel {}

    function formatDurationHMS(duration) {
        var seconds = Math.floor(duration % 60)
        var minutes = Math.floor((duration / 60) % 60)

        var ret = ""
        minutes = (minutes < 10) ? ("0" + minutes) : minutes
        ret += minutes + "分"
        seconds = (seconds < 10) ? ("0" + seconds) : seconds
        ret += seconds + "秒"

        return ret
    }

    function formatTimeHMS(milliseconds) {
        milliseconds = Math.round(milliseconds / 1000) * 1000
        var seconds = Math.floor((milliseconds / 1000) % 60)
        var minutes = Math.floor((milliseconds / (1000 * 60)) % 60)
        var hours = Math.floor((milliseconds / (1000 * 60 * 60)))

        var ret = ""
        hours = (hours < 10) ? ("0" + hours) : hours

        if (hours > 0) {
            ret += hours + ":"
        }

        minutes = (minutes < 10) ? ("0" + minutes) : minutes
        ret += minutes + ":"
        seconds = (seconds < 10) ? ("0" + seconds) : seconds
        ret += seconds

        return ret
    }

    function randomNum(minNum, maxNum) {
        switch (arguments.length) {
        case 1:
            return parseInt(Math.random() * minNum + 1, 10)
        case 2:
            return parseInt(Math.random() * (maxNum - minNum + 1) + minNum, 10)
        default:
            return 0
        }
    }

    readonly property var sampleVpaAnswer: [{
            "audio_url": "file:///oem/etc/sogou/vpa_sample_5.mp3",
            "answer": {
                "answer_text": "糖小猫刚才开小差了，你能再问一遍这个问题吗？"
            }
        }, {
            "audio_url": "file:///oem/etc/sogou/vpa_sample_4.mp3",
            "answer": {
                "answer_text": "糖小猫的大脑有点堵塞了，你稍后再问我好吗？"
            }
        }, {
            "audio_url": "file:///oem/etc/sogou/vpa_sample_3.mp3",
            "answer": {
                "answer_text": "糖小猫没有找到你问题的答案，再给我点时间好吗？"
            }
        }, {
            "audio_url": "file:///oem/etc/sogou/vpa_sample_2.mp3",
            "answer": {
                "answer_text": "糖小猫刚刚断电了，没有听到问题，你再问我一次吧！"
            }
        }, {
            "audio_url": "file:///oem/etc/sogou/vpa_sample_1.mp3",
            "answer": {
                "answer_text": "糖小猫太紧张了，没有记住主人的问题，再问一次可以吗？"
            }
        }]
}

import QtQuick 2.9

QtObject {
    // Variables
    // --------------------------------------------------
    readonly property int var_screen_width: 320
    readonly property int var_screen_height: 170

    readonly property int var_status_bar_width: 160
    readonly property int var_status_bar_height: 28

    readonly property int var_title_bar_width: 320
    readonly property int var_title_bar_height: 28
    readonly property int var_title_bar_text_width: 132

    readonly property int var_pop_margins: 20
    readonly property int var_pop_radius: 4

    readonly property int var_button_radius: 8
    readonly property int var_button_font_size: 24

    readonly property real var_scale_size: 0.96

    // 动画的时间
    readonly property int var_animation_duration: 40
    readonly property int var_drawer_enter_duration: 150
    readonly property int var_drawer_exit_duration: 150

    readonly property int var_list_cell_width: 316
    readonly property int var_list_cell_height: 56

    readonly property double var_keyboard_cell_scale: 1.5
    readonly property int var_toast_height: 56

    // Colors----固定颜色
    // --------------------------------------------------
    readonly property color color_white: "#FFFFFF"
    readonly property color color_black: "#000000"
    readonly property color color_transparent: "transparent"

    // Colors----可变颜色
    // --------------------------------------------------
    property color color_base_bg_primary
    property color color_elevation_bg_low
    property color color_elevation_bg_middle
    property color color_elevation_bg_high
    property color color_gray_contrast_strong_dark
    property color color_gray_contrast_stronger_glow
    property color color_gray_contrast_stronger_soft
    property color color_gray_contrast_strongest_light
    property color color_cyan_primary
    property color color_cyan_secondary
    property color color_yellow_primary
    property color color_yellow_secondary
    property color color_red_primary
    property color color_red_secondary

    property color color_battery_charging
    property color color_battery_lower
    property color color_battery_normal

    property color color_up_source_text
    property color color_up_trans_text
    property color color_down_source_text
    property color color_down_trans_text

    // Font Size
    readonly property int font_size_cn_64: 64
    readonly property int font_size_cn_32: 32
    readonly property int font_size_cn_28: 28
    readonly property int font_size_cn_24: 24
    readonly property int font_size_cn_22: 22
    readonly property int font_size_cn_20: 20
    readonly property int font_size_cn_18: 18
    readonly property int font_size_cn_16: 16
    readonly property int font_size_cn_14: 14
    readonly property int font_size_cn_12: 12

    readonly property int font_size_en_64: 64
    readonly property int font_size_en_32: 32
    readonly property int font_size_en_28: 28
    readonly property int font_size_en_24: 24
    readonly property int font_size_en_22: 22
    readonly property int font_size_en_20: 20
    readonly property int font_size_en_18: 18
    readonly property int font_size_en_16: 16
    readonly property int font_size_en_14: 14
    readonly property int font_size_en_12: 12

    // Images----可变图标
    // --------------------------------------------------
    property string icon_arrow_back: "qrc:/sogou/images/ic_arrow_back_white_small_18.png"
    property string icon_loading: "qrc:/sogou/images/ic_loading_blue.png"
    property string icon_loading_28: "qrc:/sogou/images/ic_loading_blue_28.png"
    property string icon_wifi_lock: "qrc:/sogou/images/ic_lock_gray.png"
    property string icon_arrow_slide_down: "qrc:/sogou/images/ic_arrow_slide_down_white.png"
    property string icon_battery_charging: "qrc:/sogou/images/ic_battery_charging_flash_white.png"
    property string icon_battery_border: "qrc:/sogou/images/ic_battery_border.png"
    property string icon_bluetooth: "qrc:/sogou/images/ic_bluetooth_white_small.png"
    property string icon_bluetooth_linked: "qrc:/sogou/images/ic_bluetooth_linked_white_small.png"
    property string icon_headset: "qrc:/sogou/images/ic_headset_white_small.png"
    property string icon_usb_flash_disk_mode: "qrc:/sogou/images/ic_usb_flash_disk_mode_white_small.png"
    property string icon_arrow_right: "qrc:/sogou/images/ic_arrow_right_line_white.png"
    property string icon_checkbox_unchecked: "qrc:/sogou/images/ic_radio_btn_white_unselected.png"
    property string icon_checkbox_checked: "qrc:/sogou/images/ic_radio_btn_blue_selected.png"
    property string icon_space_text: "qrc:/sogou/images/ic_space_text_white_24.png"
    property string icon_delect_text: "qrc:/sogou/images/ic_delect_text_white_24.png"
    property string icon_ask_wiki: "qrc:/sogou/images/ic_vpa_float_unactive.png"
    property string icon_daily_interesting_dubbing: "qrc:/sogou/images/ic_everyday_listen_and_read.png"
    property string icon_my_achievement: "qrc:/sogou/images/ic_all_my_awards.png"
    property string icon_learning_difficulty: "qrc:/sogou/images/ic_Learning_difficulty.png"
    property string icon_play_video_btn: "qrc:/sogou/images/ic_play_video_btn_white_24.png"
    property string icon_pause_video_btn: "qrc:/sogou/images/ic_pause_video_btn_white_24.png"
    property string icon_listen_and_read: "qrc:/sogou/images/ic_listen_and_read_yellow_24.png"
    property string icon_listen_and_read_disable: "qrc:/sogou/images/ic_listen_and_read_yellow_disable_24.png"
    property string icon_record_of_mine: "qrc:/sogou/images/ic_record_of_mine_white.png"
    property string icon_record_of_mine_disable: "qrc:/sogou/images/ic_record_of_mine_white_disable.png"
    property string icon_close_btn: "qrc:/sogou/images/ic_close_btn.png"
    property string icon_flower_award: "qrc:/sogou/images/ic_flower_award.png"
    property string icon_wifi_no_connect: "qrc:/sogou/images/ic_wifi_signal_4.png"
    property string icon_wifi_no_net: "qrc:/sogou/images/ic_wifi_signal_zero_white_warning_small.png"
    property string icon_switch_off: "qrc:/sogou/images/ic_switch_off_white.png"
    property string icon_switch_on: "qrc:/sogou/images/ic_switch_on_blue.png"
    property string icon_right_hand_pink: "qrc:/sogou/images/ic_right_hand_pink_middle.png"
    property string icon_left_hand_blue: "qrc:/sogou/images/ic_left_hand_blue_middle.png"
    property string icon_select: "qrc:/sogou/images/ic_right_blue_24.png"
    property string icon_volume_down: "qrc:/sogou/images/ic_volume_filled_blue_zero_24.png"
    property string icon_volume_up: "qrc:/sogou/images/ic_volume_filled_blue_two_24.png"
    property string icon_volume_mute: "qrc:/sogou/images/ic_volume_mute_blue_24.png"
    property string icon_brightness_light: "qrc:/sogou/images/ic_screen_brightness_light_yellow_24.png"
    property string icon_brightness_dark: "qrc:/sogou/images/ic_screen_brightness_dark_yellow_24.png"
    property string icon_new_words_notebook_chinese: "qrc:/sogou/images/ic_new_words_notebook_chinese.png"
    property string icon_new_words_notebook_english: "qrc:/sogou/images/ic_new_words_notebook_english.png"
    property string icon_record_unactived: "qrc:/sogou/images/ic_record_unactived_small.png"

    property string icon_default_avatar: "qrc:/sogou/images/ic_default_avatar.png"
    property string icon_bluetooth_blue: "qrc:/sogou/images/ic_bluetooth_blue.png"
    property string icon_screen_brightness: "qrc:/sogou/images/ic_screen_brightness_yellow.png"
    property string icon_auto_play_audio: "qrc:/sogou/images/ic_auto_play_video.png"
    property string icon_hand_pen_direction: "qrc:/sogou/images/ic_hand_pen_direction.png"
    property string icon_fold_line_scan: "qrc:/sogou/images/ic_fold_line_scan.png"
    property string icon_upgrade_version: "qrc:/sogou/images/ic_update_os.png"
    property string icon_wifi_signal_blue: "qrc:/sogou/images/ic_wifi_signal_blue_three.png"
    property string icon_about_us: "qrc:/sogou/images/ic_about_us.png"
    property string icon_account_login_out: "qrc:/sogou/images/ic_account_login_out.png"
    property string icon_delect_white: "qrc:/sogou/images/ic_delect_white.png"
    property string icon_feedback: "qrc:/sogou/images/ic_feedback_yellow.png"

    property string icon_ask_encyclopedia: "qrc:/sogou/images/ic_ask_encyclopedia.png"
    property string icon_new_words_notebook: "qrc:/sogou/images/ic_new_words_notebook.png"
    property string icon_practice_spoken_english: "qrc:/sogou/images/ic_practice_spoken_english.png"
    property string icon_record_key_point: "qrc:/sogou/images/ic_record_key_point.png"
    property string icon_search_dictionary: "qrc:/sogou/images/ic_search_dictionary.png"
    property string icon_search_history: "qrc:/sogou/images/ic_search_history.png"
    property string icon_setting: "qrc:/sogou/images/ic_setting.png"
    property string icon_translate_voice: "qrc:/sogou/images/ic_translate_voice.png"
    property string icon_exchange_arrow: "qrc:/sogou/images/ic_exchange_arrow_white_small.png"

    property string icon_failed: "qrc:/sogou/images/ic_failed_red.png"
    property string icon_shut_down_cancle: "qrc:/sogou/images/ic_shut_down_cancle_white.png"
    property string icon_shut_down: "qrc:/sogou/images/ic_shut_down_red.png"
    property string icon_clear_all_with_cycle: "qrc:/sogou/images/ic_clear_all_with_cycle_white.png"
    property string icon_sync_record: "qrc:/sogou/images/ic_sync_record_white_small.png"

    property string icon_volume_off_white: "qrc:/sogou/images/ic_volume_off_white_two.png"
    property string icon_volume_filled_blue: "qrc:/sogou/images/ic_volume_filled_blue_two.png"

    property string icon_auto_screen_brightness_green: "qrc:/sogou/images/ic_auto_screen_brightness_green.png"
    property string icon_auto_shut_down_green: "qrc:/sogou/images/ic_auto_shut_down_green.png"

    property string icon_video_default_image: "qrc:/sogou/images/pic_practice_spoken_english_video_default_image.png"
    property string icon_video_mask: "qrc:/sogou/images/pic_practice_spoken_english_video_mask.png"

    property string icon_export_new_words_notebook: "qrc:/sogou/images/ic_export_new_words_notebook.png"
    property string icon_export_new_words_notebook_help: "qrc:/sogou/images/ic_export_new_words_notebook_help.png"

    property string icon_tts_speed_slow_tortoise: "qrc:/sogou/images/ic_tts_speed_slow_tortoise.png"
    property string icon_tts_speed_fast_rabbit: "qrc:/sogou/images/ic_tts_speed_fast_rabbit.png"

    function getWifiLevelIcon(level) {
        return "qrc:/sogou/images/ic_signal_wifi_" + JSON.stringify(
                    level) + ".png"
    }

    function getStatusWifiLevelIcon(level) {
        return "qrc:/sogou/images/ic_wifi_signal_" + JSON.stringify(
                    level) + ".png"
    }

    function getVolumnWhiteIcon(index) {
        return "qrc:/sogou/images/ic_volume_white_" + JSON.stringify(
                    index) + ".png"
    }

    function getVolumnBlueIcon(index) {
        return "qrc:/sogou/images/ic_volume_blue_" + JSON.stringify(
                    index) + ".png"
    }
}

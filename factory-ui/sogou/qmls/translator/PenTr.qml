pragma Singleton

import QtQuick 2.9

QtObject {
    // common
    readonly property string accept: qsTr("确定", "确定") + translator.i18n
    readonly property string submit: qsTr("提交", "提交") + translator.i18n
    readonly property string cancel: qsTr("取消", "取消") + translator.i18n
    readonly property string skip: qsTr("跳过", "跳过") + translator.i18n
    readonly property string delete_: qsTr("删除", "删除") + translator.i18n
    readonly property string connect: qsTr("连接", "连接") + translator.i18n
    readonly property string re_send: qsTr("重发", "重发") + translator.i18n
    readonly property string got_it: qsTr("知道了", "知道了") + translator.i18n
    readonly property string net_error: qsTr("网络服务异常，请检查网络",
                                             "网络服务异常，请检查网络") + translator.i18n
    readonly property string net_timeout: qsTr("请求超时，请重试",
                                               "请求超时，请重试") + translator.i18n
    readonly property string para_error: qsTr("参数错误", "参数错误") + translator.i18n
    readonly property string symbol: qsTr("符", "符") + translator.i18n
    readonly property string delete_one: qsTr("删除本条", "删除本条") + translator.i18n
    readonly property string clear_all: qsTr("清空全部", "清空全部") + translator.i18n
    readonly property string synchronizing: qsTr("同步中…",
                                                 "同步中…") + translator.i18n
    readonly property string loading: qsTr("加载中…", "加载中…") + translator.i18n
    readonly property string second: qsTr("秒", "秒") + translator.i18n
    readonly property string minute: qsTr("分钟", "分钟") + translator.i18n
    readonly property string hour: qsTr("小时", "小时") + translator.i18n
    readonly property string never: qsTr("永不", "永不") + translator.i18n
    readonly property string speak: qsTr("说", "说") + translator.i18n
    readonly property string shutdown: qsTr("关机", "关机") + translator.i18n
    readonly property string shutting_down: qsTr("关机中", "关机中") + translator.i18n
    readonly property string low_power_shut_down: qsTr(
                                                      "低电量关机",
                                                      "低电量关机") + translator.i18n
    readonly property string no_sn: qsTr("您的设备序列号错误，请联系官方客服解决：400-123-7676",
                                         "您的设备序列号错误，请联系官方客服解决：400-123-7676") + translator.i18n
    readonly property string has_no_voice: qsTr("无法识别语音内容，请尽量靠近喇叭说话",
                                                "无法识别语音内容，请尽量靠近喇叭说话") + translator.i18n

    readonly property string loginout_forced: qsTr(
                                                  "当前账号已在其他设备上登录，您已被迫下线。如非本人操作，请联系官方客服解决： 400-123-7676",
                                                  "当前账号已在其他设备上登录，您已被迫下线。如非本人操作，请联系官方客服解决： 400-123-7676") + translator.i18n
    readonly property string sn_not_active: qsTr(
                                                "您的设备序列号错误，请联系官方客服解决：400-123-7676",
                                                "您的设备序列号错误，请联系官方客服解决：400-123-7676")
                                            + translator.i18n
    readonly property string sn_not_storage: qsTr(
                                                 "您的设备序列号错误，请联系官方客服解决：400-123-7676",
                                                 "您的设备序列号错误，请联系官方客服解决：400-123-7676")
                                             + translator.i18n
    readonly property string sn_forbid_use: qsTr("序列号被禁止使用, 请联系客服",
                                                 "序列号被禁止使用, 请联系客服") + translator.i18n
    readonly property string login_has_expired: qsTr(
                                                    "您的设备序列号错误，请联系官方客服解决：400-123-7676",
                                                    "您的设备序列号错误，请联系官方客服解决：400-123-7676")
                                                + translator.i18n
    readonly property string network_weak_tips: qsTr("网络状况不稳定，请检查网络",
                                                     "网络状况不稳定，请检查网络") + translator.i18n
    readonly property string error_words_btn_tips: qsTr("结果有误，点击报错",
                                                        "结果有误，点击报错") + translator.i18n
    readonly property string error_words_feedback: qsTr("感谢您的反馈，我们会尽快改进",
                                                        "感谢您的反馈，我们会尽快改进") + translator.i18n
    readonly property string primary_rank: qsTr("初级", "初级") + translator.i18n
    readonly property string middle_rank: qsTr("中级", "中级") + translator.i18n
    readonly property string high_rank: qsTr("高级", "高级") + translator.i18n
    readonly property string sample_machine: qsTr("展示样机",
                                                  "展示样机") + translator.i18n
    readonly property string loading_fail_reload: qsTr("加载失败\n轻触屏幕重新加载",
                                                       "加载失败\n轻触屏幕重新加载") + translator.i18n
    readonly property string video_play_error: qsTr("视频播放失败，请重试",
                                                    "视频播放失败，请重试") + translator.i18n

    function lowPowerWarningTips(percent) {
        return qsTr("电量低于%1%，请及时充电").arg(percent)
    }

    // WelcomePage.qml
    readonly property string active: qsTr("激活", "激活") + translator.i18n
    readonly property string welcome_use: qsTr("欢迎使用糖猫词典笔",
                                               "欢迎使用糖猫词典笔") + translator.i18n
    readonly property string welcome_active_tips: qsTr("完成激活后可以使用数据云同步服务",
                                                       "完成激活后可以使用数据云同步服务") + translator.i18n
    readonly property string connect_wlan_active: qsTr("连网激活",
                                                       "连网激活") + translator.i18n
    readonly property string cannot_activate: qsTr("暂不激活",
                                                   "暂不激活") + translator.i18n

    // WifiActivePage.qml
    readonly property string connect_wlan: qsTr("连接网络",
                                                "连接网络") + translator.i18n
    readonly property string select_net: qsTr("选取网络", "选取网络") + translator.i18n
    readonly property string input_wifi_pwd: qsTr("请输入密码",
                                                  "请输入密码") + translator.i18n
    readonly property string connect_net_error: qsTr("无法连接网络",
                                                     "无法连接网络") + translator.i18n
    readonly property string wifi_pwd_error: qsTr("无线网络密码错误",
                                                  "无线网络密码错误") + translator.i18n
    readonly property string connect_net_ess_wifi: qsTr("暂不支持连接此类型网络",
                                                        "暂不支持连接此类型网络") + translator.i18n

    // WifiConnectedPage.qml
    readonly property string connect_success: qsTr("连接成功",
                                                   "连接成功") + translator.i18n
    readonly property string connect_wifi_success: qsTr("连接网络成功",
                                                        "连接网络成功") + translator.i18n

    // LoginPage.qml
    readonly property string login_account: qsTr("账号登录",
                                                 "账号登录") + translator.i18n
    readonly property string login_after_open_cloud_space: qsTr("登录后开启您的云空间",
                                                                "登录后开启您的云空间") + translator.i18n
    readonly property string login_right_now: qsTr("立即登录",
                                                   "立即登录") + translator.i18n
    readonly property string login_not_now: qsTr("暂不登录",
                                                 "暂不登录") + translator.i18n
    readonly property string send_sms_code: qsTr("验证码已发送至",
                                                 "验证码已发送至") + translator.i18n
    readonly property string input_sms_code_error: qsTr("验证码输入错误",
                                                        "验证码输入错误") + translator.i18n
    readonly property string input_again: qsTr("重新输入", "重新输入") + translator.i18n
    readonly property string sms_code_timeout: qsTr("验证码已超时",
                                                    "验证码已超时") + translator.i18n
    readonly property string get_again: qsTr("重新获取", "重新获取") + translator.i18n
    readonly property string sms_code_error_too_much: qsTr("验证码错误次数过多, 请明天再试",
                                                           "验证码错误次数过多, 请明天再试") + translator.i18n
    readonly property string sms_code_send_too_much: qsTr("验证码获取次数太多，请明天再试",
                                                          "验证码获取次数太多，请明天再试") + translator.i18n
    readonly property string login_fail: qsTr("登录失败", "登录失败") + translator.i18n
    readonly property string phone_number_not_exist: qsTr("手机号格式错误",
                                                          "手机号格式错误") + translator.i18n
    readonly property string create_user_fail: qsTr("创建用户失败",
                                                    "创建用户失败") + translator.i18n
    readonly property string bind_dev_fail: qsTr("绑定设备出错",
                                                 "绑定设备出错") + translator.i18n
    readonly property string system_busy: qsTr("系统繁忙, 请稍后再试",
                                               "系统繁忙, 请稍后再试") + translator.i18n
    readonly property string phone_number_empty: qsTr("手机号码能为空",
                                                      "手机号码能为空") + translator.i18n
    readonly property string client_id_not_exist: qsTr("client_id不存在",
                                                       "client_id不存在") + translator.i18n
    readonly property string operate_too_much: qsTr("您操作过于频繁, 请稍后再试",
                                                    "您操作过于频繁, 请稍后再试") + translator.i18n
    readonly property string send_sms_error: qsTr("手机短信发送失败",
                                                  "手机短信发送失败") + translator.i18n

    // ActiveSuccessPage.qml
    readonly property string active_success: qsTr("激活成功!",
                                                  "激活成功!") + translator.i18n
    readonly property string start_experience: qsTr("开始体验",
                                                    "开始体验") + translator.i18n

    // InputPhonePopup.qml
    readonly property string input_phone_number: qsTr(
                                                     "请输入手机号",
                                                     "请输入手机号") + translator.i18n
    readonly property string input_sms_code: qsTr("请输入验证码",
                                                  "请输入验证码") + translator.i18n

    // UserProtocolPage.qml
    readonly property string terms_of_use: qsTr("使用条款",
                                                "使用条款") + translator.i18n
    readonly property string user_protocal: qsTr("用户协议",
                                                 "用户协议") + translator.i18n
    readonly property string privacy_policy: qsTr("隐私政策",
                                                  "隐私政策") + translator.i18n
    readonly property string children_protection_policy: qsTr("糖猫儿童个人信息保护政策",
                                                              "糖猫儿童个人信息保护政策") + translator.i18n
    readonly property string agree_user_agreement: qsTr("我已仔细阅读并同意上述条款",
                                                        "我已仔细阅读并同意上述条款") + translator.i18n
    readonly property string next_step: qsTr("下一步", "下一步") + translator.i18n
    readonly property string cannot_agree_agreement: qsTr("您还没有同意条款！",
                                                          "您还没有同意条款！") + translator.i18n

    // HomePage.qml
    readonly property string home_page: qsTr("桌面", "桌面") + translator.i18n
    readonly property string dictionary: qsTr("查词典", "查词典") + translator.i18n
    readonly property string spoken: qsTr("练口语", "练口语") + translator.i18n
    readonly property string translation: qsTr("对话翻译", "对话翻译") + translator.i18n
    readonly property string word_book: qsTr("生词本", "生词本") + translator.i18n
    readonly property string record: qsTr("录重点", "录重点") + translator.i18n
    readonly property string history: qsTr("历史记录", "历史记录") + translator.i18n
    readonly property string ask_wiki: qsTr("问百科", "问百科") + translator.i18n
    readonly property string settings: qsTr("设置", "设置") + translator.i18n

    // WifiListPage.qml
    readonly property string wifi_isconnecting: qsTr("正在连接",
                                                     "正在连接") + translator.i18n
    readonly property string wifi_connected: qsTr("网络已连接",
                                                  "网络已连接") + translator.i18n

    // DictionaryMainPage.qml
    readonly property string scan_placeholder: qsTr("请把笔头放在文字正中扫描",
                                                    "请把笔头放在文字正中扫描") + translator.i18n

    // AskWikiPage.qml
    readonly property string ask_wiki_net_error: qsTr(
                                                     "问百科需要连接网络才能使用，使用前请您先连接网络",
                                                     "问百科需要连接网络才能使用，使用前请您先连接网络") + translator.i18n

    readonly property string wiki_guide_line: qsTr("你可以这样问我",
                                                   "你可以这样问我") + translator.i18n
    readonly property string wiki_guide_line_1: qsTr("鱼为什么睁着眼睛睡觉？",
                                                     "鱼为什么睁着眼睛睡觉？") + translator.i18n
    readonly property string wiki_guide_line_2: qsTr("曹操是谁？",
                                                     "曹操是谁？") + translator.i18n
    readonly property string wiki_guide_line_3: qsTr("世界上最高的山是什么？",
                                                     "世界上最高的山是什么？") + translator.i18n
    readonly property string wiki_guide_line_4: qsTr("32乘以56等于多少？",
                                                     "32乘以56等于多少？") + translator.i18n
    readonly property string wiki_guide_line_5: qsTr("今天的天气?",
                                                     "今天的天气?") + translator.i18n

    readonly property string you_say: qsTr("您请说…", "您请说…") + translator.i18n
    readonly property string listen_and_ask: qsTr("我在听，您请问…",
                                                  "我在听，您请问…") + translator.i18n
    readonly property string sogou_wiki: qsTr("- 搜狗百科",
                                              "- 搜狗百科") + translator.i18n

    function getWeatherDetail(minTemperature, maxTemperature, airQualityIndexGrade) {
        if (airQualityIndexGrade === "") {
            return qsTr("%1-%2°").arg(minTemperature).arg(maxTemperature)
        } else {
            return qsTr("%1-%2° 空气%3").arg(minTemperature).arg(
                        maxTemperature).arg(airQualityIndexGrade)
        }
    }

    // PracticeSpokenPage.qml
    readonly property string daily_interesting_dubbing: qsTr("每日练口语",
                                                             "每日练口语") + translator.i18n
    readonly property string my_achievement: qsTr("我的成就",
                                                  "我的成就") + translator.i18n
    readonly property string dubbing_difficulty: qsTr("配音难度",
                                                      "配音难度") + translator.i18n
    readonly property string dubbing_disclaimer: qsTr(
                                                     "1.本视频仅供用户免费学习使用 2.如需观看完整版，请使用正版 3.视频片段来源于网络",
                                                     "1.本视频仅供用户免费学习使用 2.如需观看完整版，请使用正版 3.视频片段来源于网络")
                                                 + translator.i18n
    readonly property string select_difficulty_tips: qsTr(
                                                         "请先选择配音难度，选择后还可以通过本页底部的配音难度入口来调整",
                                                         "请先选择配音难度，选择后还可以通过本页底部的配音难度入口来调整")
                                                     + translator.i18n
    readonly property string dubbing_net_error: qsTr(
                                                    "每日练口语需要连接网络才能使用，使用前请您先连接网络",
                                                    "每日练口语需要连接网络才能使用，使用前请您先连接网络") + translator.i18n

    // MyAchievementPage.qml
    readonly property string get_flower: qsTr("您已获得小红花",
                                              "您已获得小红花") + translator.i18n
    readonly property string already_dubbing: qsTr("您已配音",
                                                   "您已配音") + translator.i18n
    readonly property string contain_words: qsTr("包含单词及常用词汇",
                                                 "包含单词及常用词汇") + translator.i18n
    readonly property string ge: qsTr("个", "个") + translator.i18n
    readonly property string duo: qsTr("朵", "朵") + translator.i18n
    readonly property string ju: qsTr("句", "句") + translator.i18n

    // VideoPlayView.qml
    readonly property string replay: qsTr("重 播", "重 播") + translator.i18n
    readonly property string start_reading: qsTr("开始跟读",
                                                 "开始跟读") + translator.i18n
    // SentenceListPage.qml
    readonly property string study_finish: qsTr("学习完成",
                                                "学习完成") + translator.i18n
    readonly property string score_result: qsTr("学习成果",
                                                "学习成果") + translator.i18n
    readonly property string hand_paper: qsTr("交 卷", "交 卷") + translator.i18n
    readonly property string hand_paper_tips: qsTr("通过交卷来查看最终的学习成果吧",
                                                   "通过交卷来查看最终的学习成果吧") + translator.i18n
    readonly property string fen: qsTr("分", "分") + translator.i18n
    readonly property string finish_record_tips: qsTr("点击屏幕，可以随时结束录音哦",
                                                      "点击屏幕，可以随时结束录音哦") + translator.i18n
    readonly property string error_words_tips: qsTr("标红的部分还需要多加练习哦",
                                                    "标红的部分还需要多加练习哦") + translator.i18n
    readonly property string error_server_tips: qsTr("服务异常，请重试！",
                                                     "服务异常，请重试！") + translator.i18n
    readonly property string scoring: qsTr("打分中…", "打分中…") + translator.i18n
    readonly property string dubbing_once_more: qsTr("再配一次",
                                                     "再配一次") + translator.i18n
    readonly property string exit_dubbing: qsTr("退出配音",
                                                "退出配音") + translator.i18n
    readonly property string score_text_tips1: qsTr(
                                                   "真棒，给你点赞！",
                                                   "真棒，给你点赞！") + translator.i18n
    readonly property string score_text_tips2: qsTr(
                                                   "很好，继续加油！",
                                                   "很好，继续加油！") + translator.i18n
    readonly property string score_text_tips3: qsTr("不错，流畅度待提升！",
                                                    "不错，流畅度待提升！") + translator.i18n
    readonly property string score_text_tips4: qsTr("还可以，注意发音哦！",
                                                    "还可以，注意发音哦！") + translator.i18n
    readonly property string score_text_tips5: qsTr("还需要练习，继续努力！",
                                                    "还需要练习，继续努力！") + translator.i18n
    readonly property string score_text_tips6: qsTr(
                                                   "注意一下发音吧！",
                                                   "注意一下发音吧！") + translator.i18n
    readonly property string score_text_tips7: qsTr("您还需要多加练习哦！加油！",
                                                    "您还需要多加练习哦！加油！") + translator.i18n
    readonly property string score_text_tips8: qsTr("不可以偷懒哦！加油！",
                                                    "不可以偷懒哦！加油！") + translator.i18n

    // SettingsPage.qml
    readonly property string login: qsTr("登录", "登录") + translator.i18n
    readonly property string account: qsTr("账号", "账号") + translator.i18n
    readonly property string bluetooth: qsTr("蓝牙", "蓝牙") + translator.i18n
    readonly property string brightness: qsTr("亮度", "亮度") + translator.i18n
    readonly property string volume: qsTr("声音", "声音") + translator.i18n
    readonly property string auto_voice: qsTr("自动发音", "自动发音") + translator.i18n
    readonly property string hand_direction: qsTr("握笔方向",
                                                  "握笔方向") + translator.i18n
    readonly property string fold_line_scan: qsTr("折行扫描",
                                                  "折行扫描") + translator.i18n
    readonly property string fold_line_continue_scan: qsTr("折行继续扫描",
                                                           "折行继续扫描") + translator.i18n
    readonly property string upgrade_version: qsTr("升级", "升级") + translator.i18n
    readonly property string about_us: qsTr("关于", "关于") + translator.i18n
    readonly property string connected: qsTr("已连接", "已连接") + translator.i18n
    readonly property string not_connect: qsTr("未连接", "未连接") + translator.i18n
    readonly property string opened: qsTr("已开启", "已开启") + translator.i18n
    readonly property string not_open: qsTr("未开启", "未开启") + translator.i18n
    readonly property string right_hand: qsTr("右手", "右手") + translator.i18n
    readonly property string left_hand: qsTr("左手", "左手") + translator.i18n
    readonly property string theme: qsTr("主题", "主题") + translator.i18n
    readonly property string icons: qsTr("图标", "图标") + translator.i18n
    readonly property string auto_close_screen: qsTr("自动灭屏",
                                                     "自动灭屏") + translator.i18n
    readonly property string auto_shut_down: qsTr("自动关机",
                                                  "自动关机") + translator.i18n

    // WifiSettingsPage.qml
    readonly property string my_net: qsTr("我的网络", "我的网络") + translator.i18n
    readonly property string other_net: qsTr("其它网络", "其它网络") + translator.i18n
    readonly property string ignore_net: qsTr("忽略此网络",
                                              "忽略此网络") + translator.i18n

    // UserInfoPage.qml
    readonly property string user_info: qsTr("用户信息", "用户信息") + translator.i18n
    readonly property string loginout: qsTr("退出登录", "退出登录") + translator.i18n
    readonly property string file_has_synchronize: qsTr("您有文件正在同步中，请完成后再退出！",
                                                        "您有文件正在同步中，请完成后再退出！") + translator.i18n
    readonly property string exit: qsTr("退出", "退出") + translator.i18n
    readonly property string sure_to_loginout: qsTr("您确定要退出登录吗？",
                                                    "您确定要退出登录吗？") + translator.i18n
    // AboutUsPage.qml
    readonly property string product_type: qsTr("型号", "型号") + translator.i18n
    readonly property string system_version: qsTr("系统版本",
                                                  "系统版本") + translator.i18n
    readonly property string storage: qsTr("存储空间", "存储空间") + translator.i18n
    readonly property string sn: qsTr("序列号", "序列号") + translator.i18n
    readonly property string wlan_address: qsTr("无线局域网地址",
                                                "无线局域网地址") + translator.i18n
    readonly property string bluetooth_address: qsTr("蓝牙地址",
                                                     "蓝牙地址") + translator.i18n
    readonly property string go_reset: qsTr("恢复出厂设置",
                                            "恢复出厂设置") + translator.i18n
    readonly property string reset_and_clear_data: qsTr(
                                                       "恢复出厂设置，将会抹掉您所有的本地数据，您确认要继续吗?",
                                                       "恢复出厂设置，将会抹掉您所有的本地数据，您确认要继续吗?")
                                                   + translator.i18n
    readonly property string go_continue: qsTr("继续", "继续") + translator.i18n

    // AutoVoicePage.qml
    readonly property string auto_voice_close_tips: qsTr("关闭自动发音后，查词不再进行语音播报",
                                                         "关闭自动发音后，查词不再进行语音播报") + translator.i18n
    readonly property string auto_voice_open_tips: qsTr("开启自动发音后，查词时会自动进行语音播报",
                                                        "开启自动发音后，查词时会自动进行语音播报") + translator.i18n

    // FoldLineScanPage.qml
    readonly property string fold_line_scan_tips: qsTr(
                                                      "折行继续扫描开启后，单次扫描结束后2秒内继续扫描，将会合并两次扫描结果",
                                                      "折行继续扫描开启后，单次扫描结束后2秒内继续扫描，将会合并两次扫描结果")
                                                  + translator.i18n

    // HandDirectionPage.qml
    readonly property string hand_direction_tips: qsTr("您可以按照习惯选择左右手握笔",
                                                       "您可以按照习惯选择左右手握笔") + translator.i18n

    readonly property string right_hand_hold: qsTr("右手握笔",
                                                   "右手握笔") + translator.i18n

    readonly property string left_hand_hold: qsTr("左手握笔",
                                                  "左手握笔") + translator.i18n

    // AttributeSelectPage.qml
    readonly property string theme_dark: qsTr("深色主题", "深色主题") + translator.i18n
    readonly property string theme_light: qsTr("浅色主题", "浅色主题") + translator.i18n

    // CheckVersionPage.qml
    readonly property string current_version: qsTr("当前版本",
                                                   "当前版本") + translator.i18n
    readonly property string manual_checking: qsTr("检查更新",
                                                   "检查更新") + translator.i18n
    readonly property string is_downloading: qsTr("正在下载",
                                                  "正在下载") + translator.i18n
    readonly property string the_latest_version: qsTr("目前已是最新版本",
                                                      "目前已是最新版本") + translator.i18n
    readonly property string check_version_net_error: qsTr("版本检测失败，请检查网络是否已连接",
                                                           "版本检测失败，请检查网络是否已连接") + translator.i18n
    readonly property string update_power_warning: qsTr(
                                                       "糖猫词典笔必须连接至充电设备并至少充电50%才能安装此更新",
                                                       "糖猫词典笔必须连接至充电设备并至少充电50%才能安装此更新")
                                                   + translator.i18n
    readonly property string disk_can_not_enough: qsTr("无法下载文件，本地空间已不足",
                                                       "无法下载文件，本地空间已不足") + translator.i18n

    // UpgradeVersionPage.qml
    readonly property string find_new_version: qsTr("发现新版本",
                                                    "发现新版本") + translator.i18n
    readonly property string download_update: qsTr("下载并更新",
                                                   "下载并更新") + translator.i18n
    readonly property string downloading: qsTr("下载中", "下载中") + translator.i18n
    readonly property string install_and_reboot: qsTr("立即安装",
                                                      "立即安装") + translator.i18n
    readonly property string md5_checking: qsTr("安装中…",
                                                "安装中…") + translator.i18n
    readonly property string update_content: qsTr("更新内容",
                                                  "更新内容") + translator.i18n
    readonly property string update_now: qsTr("现在升级", "现在升级") + translator.i18n
    readonly property string update_more_content: qsTr("更多信息",
                                                       "更多信息") + translator.i18n
    readonly property string update: qsTr("升 级", "升 级") + translator.i18n
    readonly property string find_new_version_tips: qsTr(
                                                        "发现系统新版本，升级即可体验更多更强大的功能",
                                                        "发现系统新版本，升级即可体验更多更强大的功能") + translator.i18n
    readonly property string force_update_tips: qsTr("系统版本过低，需要升级到最新版本才能继续使用！",
                                                     "系统版本过低，需要升级到最新版本才能继续使用！") + translator.i18n
    readonly property string update_package_error: qsTr("安装包已损坏，请重新下载",
                                                        "安装包已损坏，请重新下载") + translator.i18n
    readonly property string update_again: qsTr("重新下载",
                                                "重新下载") + translator.i18n

    // BluetoothSettingsPage.qml
    readonly property string ignore_dev: qsTr("忽略此设备",
                                              "忽略此设备") + translator.i18n
    readonly property string diaconnect: qsTr("断开连接", "断开连接") + translator.i18n
    readonly property string saved: qsTr("已保存", "已保存") + translator.i18n
    readonly property string my_dev: qsTr("我的设备", "我的设备") + translator.i18n
    readonly property string other_dev: qsTr("其它设备", "其它设备") + translator.i18n
    readonly property string connect_fail: qsTr("连接失败，请重试",
                                                "连接失败，请重试") + translator.i18n
    readonly property string bluetooth_name: qsTr("蓝牙名称",
                                                  "蓝牙名称") + translator.i18n

    // NewWordsBookPage.qml
    readonly property string new_words_notebook_english: qsTr("英文生词本",
                                                              "英文生词本") + translator.i18n
    readonly property string new_words_notebook_chinese: qsTr("中文生词本",
                                                              "中文生词本") + translator.i18n
    readonly property string export_new_words_notebook: qsTr("导出生词本",
                                                             "导出生词本") + translator.i18n
    readonly property string export_new_words_notebook_help: qsTr("导出生词本使用帮助",
                                                                  "导出生词本使用帮助") + translator.i18n
    readonly property string no_english_words: qsTr("您的生词本中暂未收藏单词哦",
                                                    "您的生词本中暂未收藏单词哦") + translator.i18n
    readonly property string no_chinese_words: qsTr("您的生词本中暂未收藏汉字哦",
                                                    "您的生词本中暂未收藏汉字哦") + translator.i18n
    readonly property string export_new_words_notebook_help_title: qsTr("当您用数据线将词典笔连接到电脑以后，使用“导出生词本”功能可以帮您导出收藏在词典笔上的生词，方便复习和查看。", "当您用数据线将词典笔连接到电脑以后，使用“导出生词本”功能可以帮您导出收藏在词典笔上的生词，方便复习和查看。") + translator.i18n
    readonly property string export_new_words_notebook_help_content: qsTr("步骤提示： \n1. 在糖猫词典笔首页进入“生词本”，点击“导出生词本”。 \n2. 选择要导出的生词本，然后全选或勾选单词。 \n3. 点击“导出”按钮。 \n4. 在词典笔上收到“导出成功”提示后，使用数据线连接词典笔和电脑，在电脑桌面上找到TEEMO DICPEN打开，您导出的文件这时候就会保存在Sogou-sdcard\\export目录下。", "步骤提示： \n1. 在糖猫词典笔首页进入“生词本”，点击“导出生词本”。 \n2. 选择要导出的生词本，然后全选或勾选单词。 \n3. 点击“导出”按钮。 \n4. 在词典笔上收到“导出成功”提示后，使用数据线连接词典笔和电脑，在电脑桌面上找到TEEMO DICPEN打开，您导出的文件这时候就会保存在Sogou-sdcard\\export目录下。") + translator.i18n

    // HistoryPage.qml
    readonly property string no_history: qsTr("您还没有查词记录哦",
                                              "您还没有查词记录哦") + translator.i18n

    // RecordPage.qml
    readonly property string create_new_record: qsTr("创建新录音",
                                                     "创建新录音") + translator.i18n
    readonly property string login_sync_record: qsTr(
                                                    "登录后您的录音文件将会保存在本地并自动同步到糖小猫云上。",
                                                    "登录后您的录音文件将会保存在本地并自动同步到糖小猫云上。")
                                                + translator.i18n
    readonly property string no_more: qsTr("没有更多了", "没有更多了") + translator.i18n
    readonly property string record_too_much: qsTr(
                                                  "最多只能录制20个音频，若需录制，请删除部分录音文件",
                                                  "最多只能录制20个音频，若需录制，请删除部分录音文件") + translator.i18n
    readonly property string sync_record_error: qsTr(
                                                    "录音同步失败，糖小猫云空间已满，请删除部分录音文件",
                                                    "录音同步失败，糖小猫云空间已满，请删除部分录音文件") + translator.i18n
    readonly property string rec_disk_can_not_enough: qsTr(
                                                          "本机存储空间已不足，无法进行录音，请删除部分录音文件",
                                                          "本机存储空间已不足，无法进行录音，请删除部分录音文件")
                                                      + translator.i18n

    // HistoryListView.qml
    readonly property string clear_all_history_warning: qsTr(
                                                            "您确认要清空全部历史记录吗？清空后将无法再找回！",
                                                            "您确认要清空全部历史记录吗？清空后将无法再找回！")
                                                        + translator.i18n

    // BookListView.qml
    readonly property string en_clear_all_words_warning: qsTr(
                                                             "您确认要清空全部英文生词本吗？清空后将无法再找回！",
                                                             "您确认要清空全部英文生词本吗？清空后将无法再找回！")
                                                         + translator.i18n
    readonly property string zh_clear_all_words_warning: qsTr(
                                                             "您确认要清空全部中文生词本吗？清空后将无法再找回！",
                                                             "您确认要清空全部中文生词本吗？清空后将无法再找回！")
                                                         + translator.i18n

    // RecordListView.qml
    readonly property string delete_record_warning: qsTr(
                                                        "您确认要删除该条录音吗，删除后将无法再找回！",
                                                        "您确认要删除该条录音吗，删除后将无法再找回！") + translator.i18n

    // DialogueTransPage.qml
    readonly property string trans_net_error_tips: qsTr(
                                                       "语音翻译需要连接网络才能使用，使用前请您先连接网络再试",
                                                       "语音翻译需要连接网络才能使用，使用前请您先连接网络再试")
                                                   + translator.i18n
    readonly property string trans_only_chinese_to_others: qsTr(
                                                               "暂时只支持中文到其它语种的翻译哦",
                                                               "暂时只支持中文到其它语种的翻译哦") + translator.i18n
    readonly property string no_trans_data_tips: qsTr("无法识别语音内容，请尽量靠近喇叭说话",
                                                      "无法识别语音内容，请尽量靠近喇叭说话") + translator.i18n

    // GuideVPopup.qml
    readonly property string trans_up_key_tip: qsTr(
                                                   "按住右侧音量上键",
                                                   "按住右侧音量上键") + translator.i18n
    readonly property string trans_down_key_tip: qsTr("按住右侧音量下键",
                                                      "按住右侧音量下键") + translator.i18n
    readonly property string speak_chinese: qsTr("说中文", "说中文") + translator.i18n
    readonly property string speak_english: qsTr("说英文", "说英文") + translator.i18n

    // DebugHidePage.qml
    readonly property string test_server: qsTr("测试服", "测试服") + translator.i18n
    readonly property string ocr_off_line: qsTr("离线", "离线") + translator.i18n
    readonly property string ocr_on_line: qsTr("在线", "在线") + translator.i18n
    readonly property string input_pwd: qsTr("请输入密码", "请输入密码") + translator.i18n
    readonly property string input_pwd_error: qsTr("输入密码错误",
                                                   "输入密码错误") + translator.i18n
    readonly property string ocr_mix_off_on_line: qsTr(
                                                      "离在线混合",
                                                      "离在线混合") + translator.i18n
    readonly property string grayscale_upgrade: qsTr("灰度升级",
                                                     "灰度升级") + translator.i18n

    // FeedbackPage.qml
    readonly property string feedback: qsTr("意见反馈", "意见反馈") + translator.i18n
    readonly property string press_record: qsTr("按住 录音",
                                                "按住 录音") + translator.i18n
    readonly property string release_finish: qsTr("松开 结束",
                                                  "松开 结束") + translator.i18n
    readonly property string submit_feedback: qsTr("提交反馈",
                                                   "提交反馈") + translator.i18n
    readonly property string feedback_tips: qsTr("请用60秒的录音描述您所遇到的问题",
                                                 "请用60秒的录音描述您所遇到的问题") + translator.i18n
    readonly property string record_finish_tips: qsTr("秒后将停止录音",
                                                      "秒后将停止录音") + translator.i18n
    readonly property string re_record: qsTr("重新录音", "重新录音") + translator.i18n
    readonly property string submiting: qsTr("提交中", "提交中") + translator.i18n
    readonly property string record_too_short: qsTr("录音时长较短",
                                                    "录音时长较短") + translator.i18n
    readonly property string feedback_submit_success: qsTr("意见反馈提交成功",
                                                           "意见反馈提交成功") + translator.i18n
    readonly property string feedback_submit_fail: qsTr("意见反馈提交失败",
                                                        "意见反馈提交失败") + translator.i18n
    readonly property string feedback_net_error: qsTr(
                                                     "意见反馈需要连接网络才能使用，使用前请您先连接网络",
                                                     "意见反馈需要连接网络才能使用，使用前请您先连接网络") + translator.i18n

    // ExportWordPage.qml
    readonly property string export_: qsTr("导出", "导出") + translator.i18n
    readonly property string export_word: qsTr("导出生词", "导出生词") + translator.i18n
    readonly property string select_export_book: qsTr("选择导出的生词本",
                                                      "选择导出的生词本") + translator.i18n
    readonly property string export_en_success: qsTr("英文生词本已导出成功，使用数据线连接电脑后，打开TEEMO DICPEN的U盘，在Sogou-sdcard\\export目录下即可查看", "英文生词本已导出成功，使用数据线连接电脑后，打开TEEMO DICPEN的U盘，在Sogou-sdcard\\export目录下即可查看") + translator.i18n
    readonly property string export_zh_success: qsTr("中文生词本已导出成功，使用数据线连接电脑后，打开TEEMO DICPEN的U盘，在Sogou-sdcard\\export目录下即可查看", "中文生词本已导出成功，使用数据线连接电脑后，打开TEEMO DICPEN的U盘，在Sogou-sdcard\\export目录下即可查看") + translator.i18n
    readonly property string export_fail: qsTr("导出失败，请重试",
                                               "导出失败，请重试") + translator.i18n
    readonly property string export_empty: qsTr("至少要选择一个哦",
                                                "至少要选择一个哦") + translator.i18n
    readonly property string export_en_words_empty: qsTr("无法导出，英文生词本中没有内容",
                                                         "无法导出，英文生词本中没有内容") + translator.i18n
    readonly property string export_zh_words_empty: qsTr("无法导出，中文生词本中没有内容",
                                                         "无法导出，中文生词本中没有内容") + translator.i18n

    // PhotoAlbumPage.qml
    readonly property string photo_album: qsTr("相册", "相册") + translator.i18n

    //dicmainpage
    readonly property string bilingual_example: qsTr("双语例句",
                                                     "双语例句") + translator.i18n
    readonly property string usa_phonetic: qsTr("美", "美") + translator.i18n
    readonly property string wrong_word_tips: qsTr("抱歉，未找到您查询的单词，请尝试重新扫描",
                                                   "抱歉，未找到您查询的单词，请尝试重新扫描") + translator.i18n
    readonly property string stitch_search: qsTr("拼接查词",
                                                 "拼接查词") + translator.i18n
    readonly property string from_sogou_search: qsTr("- 来自搜狗翻译 -",
                                                     "- 来自搜狗翻译 -") + translator.i18n
    readonly property string scan_no_result: qsTr(
                                                 "未识别到内容，请重试",
                                                 "未识别到内容，请重试") + translator.i18n

    readonly property string system_volume: qsTr("系统音量",
                                                 "系统音量") + translator.i18n
    readonly property string speaking_en_rate: qsTr("英文朗读速度",
                                                    "英文朗读速度") + translator.i18n
    readonly property string speaking_rate_tips: qsTr("可调节查词典和对话翻译的英文朗读速度",
                                                      "可调节查词典和对话翻译的英文朗读速度") + translator.i18n
}

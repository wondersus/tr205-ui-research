# 原厂动效、按键与素材

[返回研究报告](../README.md) · [基础控件](sogou/qmls/AppUI/controls/) · [按键组件](sogou/qmls/components/) · [业务页面](sogou/qmls/pages/) · [全部图片](sogou/images/)

本目录保留了原厂应用的 Qt 资源路径。看到 `qrc:/sogou/images/` 时，直接查 [sogou/images/](sogou/images/) 即可。查找某个效果时，先看下表中的事件或控件，再沿着链接查看参数和素材。时间均为代码默认值。

## 实体按键与笔尖

| 操作或信号 | 页面响应 | 代码 |
| :--- | :--- | :--- |
| 音量加、减 | 允许显示音量条时，从屏幕底部显示音量条，重新开始 2 秒隐藏计时 | [DeviceHelper 133–149](sogou/qmls/helpers/DeviceHelper.qml#L133-L149) · [VolumeSlider 15–63](sogou/qmls/components/VolumeSlider.qml#L15-L63) |
| 对话翻译中长按音量加 | 按目标语言录入，向源语言翻译。松开对应按键时结束本次录音 | [DialoguePage 238–246](sogou/qmls/pages/translation/DialoguePage.qml#L238-L246) · [DialoguePage 260–270](sogou/qmls/pages/translation/DialoguePage.qml#L260-L270) |
| 对话翻译中长按音量减 | 按源语言录入，向目标语言翻译。松开时校验当前录音方向 | [DialoguePage 249–258](sogou/qmls/pages/translation/DialoguePage.qml#L249-L258) · [DialoguePage 272–282](sogou/qmls/pages/translation/DialoguePage.qml#L272-L282) |
| 收到关机信号 | 装入关机弹窗，显示关机提示 | [DeviceHelper 151–155](sogou/qmls/helpers/DeviceHelper.qml#L151-L155) · [ShutdownComp](sogou/qmls/pages/common/ShutdownComp.qml) |
| 笔尖触发相机打开 | 检查录音、弹窗、查词页面和当前页的扫描许可，再进入查词 | [DeviceHelper 100–121](sogou/qmls/helpers/DeviceHelper.qml#L100-L121) · [DictionaryMainPage 262–287](sogou/qmls/pages/dictionary/DictionaryMainPage.qml#L262-L287) |

这些是 QML 层接收设备信号后的动作。原厂应用的底层按键扫描、去抖、长按判定和硬件驱动源码不在资源树里。

## 触控按钮与键盘

| 控件 | 反馈 | 代码 |
| :--- | :--- | :--- |
| 首页大图标 | 整块 96 × 90 区域可点，按下时不透明度降至 40% | [HomeButton](sogou/qmls/components/HomeButton.qml) · [HomePage](sogou/qmls/pages/home/HomePage.qml) |
| 通用按钮与图标键 | 按下缩至 96%，不透明度降至 40%，过渡 40 毫秒 | [AppButton 30–44](sogou/qmls/AppUI/controls/AppButton.qml#L30-L44) · [AppIconButtonEx 17–30](sogou/qmls/AppUI/controls/AppIconButtonEx.qml#L17-L30) · [BorderIconButton](sogou/qmls/components/BorderIconButton.qml) |
| 单击与双击 | 第一次点击开启 300 毫秒计时，窗口内第二次点击会取消单击并发出双击 | [AppMouseArea 10–36](sogou/qmls/AppUI/controls/AppMouseArea.qml#L10-L36) |
| 长按录音 | 分开处理按住、松开和取消事件 | [FeedbackPage 142–169](sogou/qmls/pages/settings/FeedbackPage.qml#L142-L169) · [RecordButton](sogou/qmls/components/RecordButton.qml) · [RecordButtonEx](sogou/qmls/components/RecordButtonEx.qml) |
| 播放与语音 | 播放按钮、扬声器按钮、朗读及其按压状态 | [PlayerButton](sogou/qmls/components/PlayerButton.qml) · [VoiceButtonEx](sogou/qmls/components/VoiceButtonEx.qml) · [FuncPlayBtn](sogou/qmls/pages/dictionary/showItems/FuncPlayBtn.qml) · [FuncSpeakBtn](sogou/qmls/pages/dictionary/showItems/FuncSpeakBtn.qml) |
| 删除、下载与收藏 | 图标、按压状态和业务回调 | [DeleteButtonEx](sogou/qmls/components/DeleteButtonEx.qml) · [DownloadButton](sogou/qmls/components/DownloadButton.qml) · [FuncFavorBtn](sogou/qmls/pages/dictionary/showItems/FuncFavorBtn.qml) |
| 键盘 | 按下放大至 1.5 倍，过渡 40 毫秒，按键层级上移 | [KeyboardKey 17–55](sogou/qmls/components/keyboard/KeyboardKey.qml#L17-L55) · [KeyboardDrawer](sogou/qmls/components/keyboard/KeyboardDrawer.qml) · [KeyboardPopup](sogou/qmls/popups/KeyboardPopup.qml) · [三种键盘布局](sogou/qmls/components/keyboard/) |
| 设置开关与列表 | 开关切换图片，卡片按下缩小并变暗 | [AppSwitch](sogou/qmls/AppUI/controls/AppSwitch.qml) · [SysSettingsPage 108–160](sogou/qmls/pages/settings/SysSettingsPage.qml#L108-L160) |

## 动画与绘制

| 效果 | 如何实现 | 代码 |
| :--- | :--- | :--- |
| 右滑返回与回弹 | 左边缘拖动，松手时判断位移。回弹 200 毫秒，前一页进入 400 毫秒 | [AppPageStack 11–80](sogou/qmls/AppUI/controls/AppPageStack.qml#L11-L80) |
| 抽屉滑入滑出 | 改变抽屉展开比例，进出各 150 毫秒 | [AppDrawer](sogou/qmls/AppUI/controls/AppDrawer.qml) · [AppDrawerEx](sogou/qmls/AppUI/controls/AppDrawerEx.qml) · [AppVDrawer](sogou/qmls/AppUI/controls/AppVDrawer.qml) |
| 分页指示 | 选中短条变色，首页渐变 200 毫秒 | [AppPageIndicator](sogou/qmls/AppUI/controls/AppPageIndicator.qml) · [SentencePageIndicator](sogou/qmls/pages/spoken/SentencePageIndicator.qml) · [DialogueTransPage](sogou/qmls/pages/translation/DialogueTransPage.qml) |
| 列表侧滑删除 | 滑动超过操作区宽度的五分之一时展开，否则收回，过渡 120 毫秒 | [SlideDeleteRow 14–42](sogou/qmls/components/SlideDeleteRow.qml#L14-L42) |
| 加载旋转 | 默认每秒旋转 360°，无限循环 | [AppRotationImage 11–18](sogou/qmls/AppUI/controls/AppRotationImage.qml#L11-L18) · [WifiListView](sogou/qmls/components/WifiListView.qml) |
| 文字滚动和光标 | 跑马灯默认每 50 毫秒移动 1 像素，输入光标每 750 毫秒切换显隐，占位文字渐变 200 毫秒 | [AppRollingText 101–145](sogou/qmls/AppUI/controls/AppRollingText.qml#L101-L145) · [AppTextEdit 23–55](sogou/qmls/AppUI/controls/AppTextEdit.qml#L23-L55) |
| 扬声器播放 | 定时器默认每 400 毫秒切换一帧，循环使用三张白色或蓝色图，停止后恢复静态图 | [VoiceIcon](sogou/qmls/components/VoiceIcon.qml) · [AppThemeBase 190–198](sogou/qmls/AppUI/styles/AppThemeBase.qml#L190-L198) |
| 录音波形 | 录音音量驱动 Canvas 曲线，问答、翻译和配音共用一份脚本 | [waveHelper.js](sogou/qmls/files/waveHelper.js) · [QuestionComponent](sogou/qmls/pages/wiki/QuestionComponent.qml) · [DialoguePage](sogou/qmls/pages/translation/DialoguePage.qml) · [DubbingComp](sogou/qmls/pages/spoken/DubbingComp.qml) |
| 柱形音量与倒影 | 将新采样插到列表头部，配合镜像显示 | [RecordSplComponent](sogou/qmls/components/RecordSplComponent.qml) · [RecordPage](sogou/qmls/pages/record/RecordPage.qml) |
| 进度与倒计时 | 数值变化时重绘圆弧，另有播放进度条与倒计时组件 | [AppCircularProgress](sogou/qmls/AppUI/controls/AppCircularProgress.qml) · [PlayerProgressBar](sogou/qmls/components/PlayerProgressBar.qml) · [AppCountDownTimer](sogou/qmls/AppUI/controls/AppCountDownTimer.qml) |
| 笔顺动画 | 点击后加载运行时提供的 GIF 地址，关闭时暂停并释放。资源中含按钮和米字格底图 | [FuncGifBtn 90–175](sogou/qmls/pages/dictionary/showItems/FuncGifBtn.qml#L90-L175) · [ZhWordGifItem](sogou/qmls/pages/dictionary/showItems/ZhWordGifItem.qml) |
| 阴影与反色 | 通用图形效果，具体使用由调用方决定 | [BoxShadow](sogou/qmls/AppUI/styles/effects/BoxShadow.qml) · [ElevationEffect](sogou/qmls/AppUI/styles/effects/ElevationEffect.qml) · [InvertedEffect](sogou/qmls/AppUI/styles/effects/InvertedEffect.qml) |

尺寸、颜色和动效参数集中在 [AppThemeBase](sogou/qmls/AppUI/styles/AppThemeBase.qml)、[AppThemeDark](sogou/qmls/AppUI/styles/AppThemeDark.qml) 和 [AppThemeLight](sogou/qmls/AppUI/styles/AppThemeLight.qml)。调用方可以覆盖某些组件的默认时长。

## 图片预览

以下 98 张图保留原始尺寸和透明通道。白色图标适合在 GitHub 深色模式下查看。音量和信号图按帧或等级排列。

### 首页

| 左侧 | 中间 | 右侧 |
| :---: | :---: | :---: |
| ![查词典](sogou/images/ic_search_dictionary.png)<br>查词典 | ![练口语](sogou/images/ic_practice_spoken_english.png)<br>练口语 | ![生词本](sogou/images/ic_new_words_notebook.png)<br>生词本 |
| ![历史记录](sogou/images/ic_search_history.png)<br>历史记录 | ![对话翻译](sogou/images/ic_translate_voice.png)<br>对话翻译 | ![录重点](sogou/images/ic_record_key_point.png)<br>录重点 |
| ![问百科](sogou/images/ic_ask_encyclopedia.png)<br>问百科 | ![设置](sogou/images/ic_setting.png)<br>设置 | — |

### 成组素材

| 用途 | 素材 |
| :--- | :--- |
| 播放帧 · 白色 | ![ic_volume_white_0](sogou/images/ic_volume_white_0.png) ![ic_volume_white_1](sogou/images/ic_volume_white_1.png) ![ic_volume_white_2](sogou/images/ic_volume_white_2.png) |
| 播放帧 · 蓝色 | ![ic_volume_blue_0](sogou/images/ic_volume_blue_0.png) ![ic_volume_blue_1](sogou/images/ic_volume_blue_1.png) ![ic_volume_blue_2](sogou/images/ic_volume_blue_2.png) |
| 音量与静音 | ![ic_volume_filled_blue_two](sogou/images/ic_volume_filled_blue_two.png) ![ic_volume_filled_blue_two_24](sogou/images/ic_volume_filled_blue_two_24.png) ![ic_volume_filled_blue_zero_24](sogou/images/ic_volume_filled_blue_zero_24.png) ![ic_volume_mute_blue_24](sogou/images/ic_volume_mute_blue_24.png) ![ic_volume_off_white_two](sogou/images/ic_volume_off_white_two.png) |
| 网络列表 · 1 至 4 级 | ![ic_signal_wifi_1](sogou/images/ic_signal_wifi_1.png) ![ic_signal_wifi_2](sogou/images/ic_signal_wifi_2.png) ![ic_signal_wifi_3](sogou/images/ic_signal_wifi_3.png) ![ic_signal_wifi_4](sogou/images/ic_signal_wifi_4.png) |
| 状态栏 · 1 至 4 级 | ![ic_wifi_signal_1](sogou/images/ic_wifi_signal_1.png) ![ic_wifi_signal_2](sogou/images/ic_wifi_signal_2.png) ![ic_wifi_signal_3](sogou/images/ic_wifi_signal_3.png) ![ic_wifi_signal_4](sogou/images/ic_wifi_signal_4.png) |
| 连接与外设 | ![ic_bluetooth_blue](sogou/images/ic_bluetooth_blue.png) ![ic_bluetooth_linked_white_small](sogou/images/ic_bluetooth_linked_white_small.png) ![ic_bluetooth_white_small](sogou/images/ic_bluetooth_white_small.png) ![ic_headset_white_small](sogou/images/ic_headset_white_small.png) ![ic_lock_gray](sogou/images/ic_lock_gray.png) ![ic_usb_flash_disk_mode_white_small](sogou/images/ic_usb_flash_disk_mode_white_small.png) ![ic_wifi_signal_blue_three](sogou/images/ic_wifi_signal_blue_three.png) ![ic_wifi_signal_zero_white_warning_small](sogou/images/ic_wifi_signal_zero_white_warning_small.png) |
| 电量与关机 | ![ic_auto_shut_down_green](sogou/images/ic_auto_shut_down_green.png) ![ic_battery_border](sogou/images/ic_battery_border.png) ![ic_battery_charging_flash_white](sogou/images/ic_battery_charging_flash_white.png) ![ic_shut_down_cancle_white](sogou/images/ic_shut_down_cancle_white.png) ![ic_shut_down_red](sogou/images/ic_shut_down_red.png) |
| 播放、朗读与录音 | ![ic_auto_play_video](sogou/images/ic_auto_play_video.png) ![ic_everyday_listen_and_read](sogou/images/ic_everyday_listen_and_read.png) ![ic_listen_and_read_yellow_24](sogou/images/ic_listen_and_read_yellow_24.png) ![ic_listen_and_read_yellow_disable_24](sogou/images/ic_listen_and_read_yellow_disable_24.png) ![ic_pause_video_btn_white_24](sogou/images/ic_pause_video_btn_white_24.png) ![ic_play_video_btn_white_24](sogou/images/ic_play_video_btn_white_24.png) ![ic_record_of_mine_white](sogou/images/ic_record_of_mine_white.png) ![ic_record_of_mine_white_disable](sogou/images/ic_record_of_mine_white_disable.png) ![ic_record_unactived_small](sogou/images/ic_record_unactived_small.png) ![ic_sync_record_white_small](sogou/images/ic_sync_record_white_small.png) ![ic_tts_speed_fast_rabbit](sogou/images/ic_tts_speed_fast_rabbit.png) ![ic_tts_speed_slow_tortoise](sogou/images/ic_tts_speed_slow_tortoise.png) ![ic_vpa_float_unactive](sogou/images/ic_vpa_float_unactive.png) |
| 加载与结果 | ![ic_failed_red](sogou/images/ic_failed_red.png) ![ic_loading_blue](sogou/images/ic_loading_blue.png) ![ic_loading_blue_28](sogou/images/ic_loading_blue_28.png) ![ic_right_blue_24](sogou/images/ic_right_blue_24.png) |
| 开关与单选 | ![ic_radio_btn_blue_selected](sogou/images/ic_radio_btn_blue_selected.png) ![ic_radio_btn_white_unselected](sogou/images/ic_radio_btn_white_unselected.png) ![ic_switch_off_white](sogou/images/ic_switch_off_white.png) ![ic_switch_on_blue](sogou/images/ic_switch_on_blue.png) |
| 握笔方向与折行 | ![ic_fold_line_scan](sogou/images/ic_fold_line_scan.png) ![ic_hand_pen_direction](sogou/images/ic_hand_pen_direction.png) ![ic_left_hand_blue_middle](sogou/images/ic_left_hand_blue_middle.png) ![ic_right_hand_pink_middle](sogou/images/ic_right_hand_pink_middle.png) |
| 屏幕与亮度 | ![ic_auto_screen_brightness_green](sogou/images/ic_auto_screen_brightness_green.png) ![ic_screen_brightness_dark_yellow_24](sogou/images/ic_screen_brightness_dark_yellow_24.png) ![ic_screen_brightness_light_yellow_24](sogou/images/ic_screen_brightness_light_yellow_24.png) ![ic_screen_brightness_yellow](sogou/images/ic_screen_brightness_yellow.png) |
| 键盘与删除 | ![ic_clear_all_with_cycle_white](sogou/images/ic_clear_all_with_cycle_white.png) ![ic_delect_text_white_24](sogou/images/ic_delect_text_white_24.png) ![ic_delect_white](sogou/images/ic_delect_white.png) ![ic_space_text_white_24](sogou/images/ic_space_text_white_24.png) |
| 导航与切换 | ![ic_arrow_back_white_small_18](sogou/images/ic_arrow_back_white_small_18.png) ![ic_arrow_right_line_white](sogou/images/ic_arrow_right_line_white.png) ![ic_arrow_slide_down_white](sogou/images/ic_arrow_slide_down_white.png) ![ic_close_btn](sogou/images/ic_close_btn.png) ![ic_exchange_arrow_white_small](sogou/images/ic_exchange_arrow_white_small.png) |
| 生词本与笔顺 | ![ic_collect_to_new_words_notebook_blue_24](sogou/images/ic_collect_to_new_words_notebook_blue_24.png) ![ic_collect_to_new_words_notebook_filled_blue_24](sogou/images/ic_collect_to_new_words_notebook_filled_blue_24.png) ![ic_export_new_words_notebook](sogou/images/ic_export_new_words_notebook.png) ![ic_export_new_words_notebook_help](sogou/images/ic_export_new_words_notebook_help.png) ![ic_new_words_notebook_chinese](sogou/images/ic_new_words_notebook_chinese.png) ![ic_new_words_notebook_english](sogou/images/ic_new_words_notebook_english.png) ![ic_rice_grid_red](sogou/images/ic_rice_grid_red.png) ![ic_text_strokes](sogou/images/ic_text_strokes.png) |
| 奖励与成就 | ![ic_all_my_awards](sogou/images/ic_all_my_awards.png) ![ic_flower_award](sogou/images/ic_flower_award.png) ![ic_golden_stars](sogou/images/ic_golden_stars.png) |
| 账号、反馈与系统 | ![ic_about_us](sogou/images/ic_about_us.png) ![ic_account_login_out](sogou/images/ic_account_login_out.png) ![ic_default_avatar](sogou/images/ic_default_avatar.png) ![ic_feedback_yellow](sogou/images/ic_feedback_yellow.png) ![ic_update_os](sogou/images/ic_update_os.png) |
| 口语练习 | ![ic_Learning_difficulty](sogou/images/ic_Learning_difficulty.png) ![pic_practice_spoken_english_video_default_image](sogou/images/pic_practice_spoken_english_video_default_image.png) ![pic_practice_spoken_english_video_mask](sogou/images/pic_practice_spoken_english_video_mask.png) |
| 开机静帧 | ![ic_boot_static_frame](sogou/images/ic_boot_static_frame.png) |

## 收录范围

- 目录内含 212 个 QML 文件、6 个 JavaScript 文件、3 份 `qmldir` 声明和 98 张 PNG。报告统计的是原厂应用的完整资源树，这里收录其中 319 个文件。排除了含工程口令的调试页、三份协议或隐私正文，以及编译后的翻译目录文件。中文控件文案可查 [PenTr.qml](sogou/qmls/translator/PenTr.qml)。
- 保留原厂路径和名称。部分路由仍指向已排除的页面。原厂 [AppUI 模块声明](sogou/qmls/AppUI/qmldir) 还列出 `AppThemeNormal.qml` 和 `AppTitleBar.qml`，本次样本的两棵资源树均未包含这两个文件。
- 本目录供阅读和比对。运行原界面还依赖原厂注册的 Qt 类型、设备服务和资源映射。运行时获取的笔顺 GIF、音视频内容及底层程序不在本目录中。
- 原厂代码和图片的权利归各自权利人。仓库未对这些材料另行授予开源许可。

import 'package:flutter/material.dart';
import 'package:hcm_gui/component/setting/setting.dart';
import 'package:hcm_gui/component/setting/settings_item.dart';

class SettingView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var settingsItem = [
      SettingsItem(
        iconPath: 'assets/img/set_auto_login.svg',
        title: '자동 로그인 설정',
        onTapCallback: () {},
        type: TrailingType.toggle,
      ),
      SettingsItem(
        iconPath: 'assets/img/set_link_app.svg',
        title: '내 포인트 내역',
        onTapCallback: () {},
        type: TrailingType.text,
        tailText: "103,200 P",
      ),
      SettingsItem(
        // iconPath: 'assets/img/set_link_app.svg',
        title: '공지사항',
        isNew: true,
        onTapCallback: () {}, type: TrailingType.none,
      ),
    ];

    return Scaffold(
      body: Center(
        child: HCSettings(items: settingsItem),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hcm_gui/component/button/hc_button.dart';
import 'package:hcm_gui/component/dialog/dialog.dart';
import 'package:hcm_gui/hc_gui.dart';
import 'package:hcm_gui_example/hcm_gui/button_view.dart';
import 'package:hcm_gui_example/hcm_gui/card_view.dart';
import 'package:hcm_gui_example/hcm_gui/dialog_view.dart';
import 'package:hcm_gui_example/hcm_gui/setting_view.dart';

/// 다이얼로그 호스트가 사용할 navigatorKey.
/// MaterialApp.navigatorKey 와 HCGui 양쪽에 동일하게 연결한다.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  // hcm_gui 다이얼로그를 바닐라(showDialog) 방식으로 동작시키기 위한 설정.
  HCGui.initWithNavigatorKey(navigatorKey);

  runApp(MaterialApp(
    navigatorKey: navigatorKey,
    theme: ThemeData(
      fontFamily: 'SpoqaHanSans',
    ),
    home: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
                onPressed: () => _push(context, CardView()),
                child: Text('카드위젯 테스트')),
            OutlinedButton(
                onPressed: () => _push(context, ButtonView()),
                child: Text('버튼 테스트')),
            OutlinedButton(
                onPressed: () => _push(context, DialogView()),
                child: Text('다이어로그 테스트')),
            OutlinedButton(
                onPressed: () => _push(context, SettingView()),
                child: Text('setting 테스트')),
            HCButton.outlineButton(
                "로딩 다이얼로그", () => HCDialog.showLoading(isBarrier: false)),
            HCButton.outlineButton("다이얼로그 닫기", () => HCDialog.closeLoading()),
            HCButton.outlineButton(
              "다이얼로그 열고닫기",
              () {
                HCDialog.closeLoading();
                HCDialog.showLoading(isBarrier: false);
              },
            ),
            HCButton.outlineButton(
                "asdsad",
                () => HCDialog.textDialog2Button(() => null, () => null,
                    msg: "asdasd", buttonText1: '123123', buttonText2: '321312'))
          ],
        ),
      ),
    );
  }
}

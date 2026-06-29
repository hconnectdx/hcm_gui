import 'package:flutter/widgets.dart';

import 'host/hc_dialog_host.dart';

export 'host/hc_dialog_host.dart';

/// hcm_gui 전역 설정 진입점.
///
/// 앱 시작 시 한 번 호출해 다이얼로그 호스트를 지정한다.
///
/// 기본(바닐라) 사용:
/// ```dart
/// final navKey = GlobalKey<NavigatorState>();
/// HCGui.initWithNavigatorKey(navKey);
/// // MaterialApp(navigatorKey: navKey, ...)
/// ```
///
/// 커스텀(GetX/go_router 등):
/// ```dart
/// HCGui.configure(dialogHost: MyDialogHost());
/// ```
class HCGui {
  HCGui._();

  static HCDialogHost? _dialogHost;

  /// 기본 구현([HCNavigatorKeyDialogHost])으로 설정한다.
  /// [key]는 반드시 MaterialApp.navigatorKey에도 동일하게 지정해야 한다.
  static void initWithNavigatorKey(GlobalKey<NavigatorState> key) {
    _dialogHost = HCNavigatorKeyDialogHost(key);
  }

  /// 임의의 [HCDialogHost] 구현체를 주입한다.
  static void configure({required HCDialogHost dialogHost}) {
    _dialogHost = dialogHost;
  }

  /// 현재 설정된 다이얼로그 호스트. 미설정 시 명확한 에러를 던진다.
  static HCDialogHost get dialogHost =>
      _dialogHost ??
      (throw StateError(
        'HCGui가 초기화되지 않았습니다. 앱 시작 시 '
        'HCGui.initWithNavigatorKey(...) 또는 HCGui.configure(...)를 호출하세요.',
      ));
}

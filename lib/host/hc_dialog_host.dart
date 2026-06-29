import 'package:flutter/material.dart';

/// 다이얼로그를 띄우고 닫는 "행위"의 추상화.
///
/// hcm_gui는 이 인터페이스로만 다이얼로그를 제어하므로,
/// 소비 앱은 자신이 쓰는 라이브러리(순수 Navigator / GetX / go_router 등)에 맞춰
/// 구현체를 갈아끼울 수 있다. (제어의 역전)
abstract interface class HCDialogHost {
  /// [dialog] 위젯을 다이얼로그로 띄운다.
  Future<T?> show<T>(
    Widget dialog, {
    bool barrierDismissible = true,
    Color? barrierColor,
  });

  /// 현재 떠 있는 다이얼로그를 닫는다.
  void dismiss<T>([T? result]);

  /// 다이얼로그가 열려 있는지 여부.
  bool get isOpen;
}

/// 기본 구현 — 순수 Flutter.
///
/// 앱이 [GlobalKey]<[NavigatorState]>를 MaterialApp.navigatorKey에 연결해 두면,
/// 이 호스트는 그 키를 통해 BuildContext 없이도 [showDialog]를 호출할 수 있다.
/// 덕분에 `HCDialog.textDialog(...)` 같은 context-free 정적 API가 그대로 유지된다.
class HCNavigatorKeyDialogHost implements HCDialogHost {
  final GlobalKey<NavigatorState> navigatorKey;
  bool _open = false;

  HCNavigatorKeyDialogHost(this.navigatorKey);

  @override
  Future<T?> show<T>(
    Widget dialog, {
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    final context = navigatorKey.currentContext;
    if (context == null) {
      throw StateError(
        'HCNavigatorKeyDialogHost: navigatorKey가 아직 위젯 트리에 연결되지 않았습니다. '
        'MaterialApp(navigatorKey: ...)에 동일한 키를 지정했는지 확인하세요.',
      );
    }
    _open = true;
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black54,
      builder: (_) => dialog,
    ).whenComplete(() => _open = false);
  }

  @override
  void dismiss<T>([T? result]) => navigatorKey.currentState?.pop<T>(result);

  @override
  bool get isOpen => _open;
}

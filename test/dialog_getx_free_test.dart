import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hcm_gui/component/dialog/dialog.dart';
import 'package:hcm_gui/hc_gui.dart';

/// GetX-free 재설계 후 다이얼로그가 navigatorKey 바닐라 경로로
/// 실제로 뜨고/닫히고, 날짜검색 다이얼로그의 StatefulWidget 상태가
/// 동작하는지 런타임 검증한다.
void main() {
  final navKey = GlobalKey<NavigatorState>();

  Widget host(Widget child) {
    HCGui.initWithNavigatorKey(navKey);
    return MaterialApp(
      navigatorKey: navKey,
      home: Scaffold(body: Builder(builder: (_) => child)),
    );
  }

  testWidgets('textDialog: 메시지/버튼 렌더 후 onClick → dismiss로 닫힘',
      (tester) async {
    var clicked = false;
    await tester.pumpWidget(host(
      Builder(
        builder: (context) => ElevatedButton(
          onPressed: () => HCDialog.textDialog(
            () {
              clicked = true;
              HCGui.dialogHost.dismiss();
            },
            msg: '안녕하세요 메시지',
            buttonText: '확인',
          ),
          child: const Text('open'),
        ),
      ),
    ));

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    // 다이얼로그가 떴다
    expect(find.text('안녕하세요 메시지'), findsOneWidget);
    expect(find.text('확인'), findsOneWidget);
    expect(HCGui.dialogHost.isOpen, isTrue);

    // 확인 → onClick → dismiss
    await tester.tap(find.text('확인'));
    await tester.pumpAndSettle();
    expect(clicked, isTrue);
    expect(find.text('안녕하세요 메시지'), findsNothing);
  });

  testWidgets('showLoading/closeLoading: 인디케이터 표시 후 닫힘', (tester) async {
    await tester.pumpWidget(host(
      Builder(
        builder: (context) => ElevatedButton(
          onPressed: () => HCDialog.showLoading(isBarrier: false),
          child: const Text('loading'),
        ),
      ),
    ));

    await tester.tap(find.text('loading'));
    await tester.pump(); // 다이얼로그 push
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    HCDialog.closeLoading();
    await tester.pumpAndSettle();
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('dateSearchDialog: 프리셋 버튼 탭으로 상태 변경(StatefulWidget) 동작',
      (tester) async {
    await tester.pumpWidget(host(
      Builder(
        builder: (context) => ElevatedButton(
          onPressed: () => HCDialog.dateSearchDialog2Msg2Button(
            context,
            () => HCGui.dialogHost.dismiss(),
            (s, e) {},
            mainMsg: '조회기간',
            subMsg: '최근 3년 내 최대 90일',
          ),
          child: const Text('date'),
        ),
      ),
    ));

    await tester.tap(find.text('date'));
    await tester.pumpAndSettle();

    expect(find.text('조회기간'), findsOneWidget);
    expect(find.text('7일'), findsOneWidget);

    // 프리셋 탭 → setState 기반 리빌드가 예외 없이 동작
    await tester.tap(find.text('7일'));
    await tester.pumpAndSettle();
    expect(find.text('조회기간'), findsOneWidget); // 여전히 열려있음
  });
}

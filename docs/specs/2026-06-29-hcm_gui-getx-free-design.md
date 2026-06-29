# hcm_gui — GetX 의존 제거 및 라이브러리-중립 재설계

- 날짜: 2026-06-29
- 대상 패키지: `hcm_gui` (ref 0.1.9 기준, 브랜치 `feat/getx-free`)
- 작성 배경: hcm_gui가 상태관리/네비게이션을 GetX(`get`)에 강하게 묶고 있어, 이 패키지를 쓰는 앱이 GetX 사용을 강요받음. 다른 프로젝트가 riverpod + go_router 등 임의의 조합을 쓸 수 있도록, 패키지를 특정 라이브러리에 묶이지 않게 재설계한다.

## 1. 목표 / 비목표

### 목표
- hcm_gui에서 `get` 의존을 **완전히 제거**한다 (pubspec에서 `get` 삭제가 완료 신호).
- 라이브러리-중립: 패키지는 "어떻게 다이얼로그를 띄우는지/번역하는지"를 모른다.
- 기본 동작은 **순수 Flutter(바닐라)** 로 제공해 설정 없이도(또는 최소 설정으로) 동작한다.
- 네비게이션/오버레이 같은 **행위**는 소비 앱이 **재정의(override)** 할 수 있다 (제어의 역전).
- 기존 공개 호출부 시그니처(`HCDialog.textDialog(...)`, `HCButton.textButton(...)`)는 최대한 유지해 다른 hconnect 프로젝트의 호출부 파손을 최소화한다.

### 비목표
- 소비 앱(iccoli-mobile) 전체의 탈-GetX는 이번 범위가 아니다 (별도 후속 작업).
- `hcm_core`, `hcm_healthkit` 재설계는 이번 범위가 아니다 (gui 검증 후 동일 패턴 적용 예정). `hcm_healthkit`은 이미 GetX-free.
- 디자인/스타일 변경 없음. 시각적 결과물은 동일해야 한다.

## 2. 현재 GetX 결합 표면 (분석 결과)

hcm_gui의 GetX 사용은 성격이 다른 3종류로 나뉜다.

| 종류 | 위치 | 성격 |
|---|---|---|
| **B. 네비게이션/오버레이** | `dialog.dart`: `Get.dialog`×6, `Get.back`×2, `Get.isDialogOpen`×1 | 앱 라우팅과 만나는 **경계** → 재정의 훅 필요 |
| **A. 내부 반응형 상태** | `dialog.dart`: 날짜피커 `static Rx*` + `Obx`×3 / `hc_button.dart`: 미사용 `RxInt` | 패키지 내부에 숨겨야 할 상태 → 주입 불필요 |
| **C. i18n** | `dialog.dart` `.tr`×2, `ui_card.dart` `.tr`×3, `enum_health_index.dart` `.tr`×8, `translation.dart`의 `AppTranslation extends Translations` | 단순 데이터 → 파라미터/키로 외부화 |

소비 앱(iccoli-mobile)이 실제 호출하는 표면: `HCButton.textButton`, `HCDialog.textDialog`, `HCDialog.showLoading`, `HCDialog.closeLoading` 뿐. 날짜검색 다이얼로그·측정 다이얼로그·`.tr` 경로는 미사용 → 우리 앱 마이그레이션 리스크 낮음.

## 3. 설계

### 3-A. 네비게이션 경계(B) — 교체 가능한 이음새 + 바닐라 기본 구현

다이얼로그를 **띄우고/닫는 행위**를 인터페이스로 추상화한다.

```dart
// lib/host/hc_dialog_host.dart
abstract interface class HCDialogHost {
  Future<T?> show<T>(Widget dialog, {bool barrierDismissible, Color? barrierColor});
  void dismiss<T>([T? result]);
  bool get isOpen;
}

// 기본 구현: 순수 Flutter. navigatorKey 하나로 context 없이 동작.
class HCNavigatorKeyDialogHost implements HCDialogHost {
  final GlobalKey<NavigatorState> navigatorKey;
  bool _open = false;
  HCNavigatorKeyDialogHost(this.navigatorKey);

  @override
  Future<T?> show<T>(Widget dialog,
      {bool barrierDismissible = true, Color? barrierColor}) {
    _open = true;
    return showDialog<T>(
      context: navigatorKey.currentContext!,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      builder: (_) => dialog,
    ).whenComplete(() => _open = false);
  }

  @override
  void dismiss<T>([T? result]) => navigatorKey.currentState?.pop(result);

  @override
  bool get isOpen => _open;
}
```

설정 진입점:

```dart
// lib/hc_gui.dart
class HCGui {
  static HCDialogHost? _host;

  /// 기본(바닐라): 앱이 navigatorKey만 넘기면 끝
  static void initWithNavigatorKey(GlobalKey<NavigatorState> key) =>
      _host = HCNavigatorKeyDialogHost(key);

  /// 완전 커스텀: GetX/go_router 등 어댑터 주입
  static void configure({required HCDialogHost dialogHost}) => _host = dialogHost;

  static HCDialogHost get host =>
      _host ?? (throw StateError(
          'HCGui 미초기화: 앱 시작 시 HCGui.initWithNavigatorKey(...) 또는 configure(...) 호출 필요'));
}
```

`HCDialog` 내부 기계적 치환:
- `Get.dialog(w, barrierDismissible:, barrierColor:)` → `HCGui.host.show(w, ...)`
- `Get.back()` → `HCGui.host.dismiss()`
- `Get.isDialogOpen` → `HCGui.host.isOpen`

`HCDialog.*` static 메서드 시그니처는 그대로 유지(컨텍스트 비요구). 재정의 예시(GetX 쓰는 프로젝트):

```dart
class GetXDialogHost implements HCDialogHost {
  Future<T?> show<T>(w, {barrierDismissible = true, barrierColor}) =>
      Get.dialog<T>(w, barrierDismissible: barrierDismissible, barrierColor: barrierColor);
  void dismiss<T>([result]) => Get.back<T>(result: result);
  bool get isOpen => Get.isDialogOpen ?? false;
}
// HCGui.configure(dialogHost: GetXDialogHost());
```

### 3-B. 내부 상태(A) — StatefulWidget으로 캡슐화

날짜검색 다이얼로그의 `static RxInt selectedButtonIndex / Rx<DateTime> startDate, endDate / RxInt selectSearch` + `Obx`×3 을 하나의 private `StatefulWidget`(`_DateSearchDialogContent`)으로 옮긴다.
- `.value = x` → `setState(() => _x = x)`
- `Obx(() => ...)` → 일반 `build()` (setState가 리빌드)
- `dateSearchDialog2Msg2Button(...)`는 이 위젯을 만들어 `HCGui.host.show(...)`로 띄운다.

부수 효과(개선): static 가변 상태가 다이얼로그 재오픈 시 이전 선택을 유지하던 **잠재 버그가 해소**된다. 앱은 이 상태를 알 필요가 없다(주입 훅 없음).

`hc_button.dart`의 미사용 `static RxInt selectedButtonIndex`는 삭제 → `get` import 제거.

### 3-C. i18n(C) — 패키지는 번역하지 않는다 (텍스트는 데이터)

**결정: translator 주입 추상화는 두지 않는다.** UI 컴포넌트는 번역을 모르고, 완성된 텍스트를 받기만 한다. 현지화는 전적으로 소비 앱 책임 → 어떤 i18n 라이브러리(gen_l10n / easy_localization / slang / 자체 Map)와도 무관.

- **위젯류**(dialog, card): 내부 `.tr` 사용 지점을 **문자열 파라미터로 외부화**한다. 예) `showMeasureLottieDialog`에 `String title`, `String description`(또는 필요한 텍스트) 파라미터 추가. `ui_card`의 `'lowness'.tr` 등 라벨도 파라미터로 받는다.
- **enum**(`enum_health_index`): 텍스트 대신 **안정적인 키(또는 원시값)를 노출**한다. 예) `String get labelKey => switch (this) { heartRate => 'heart_rate', ... }`. 번역은 호출부가 수행(`index.labelKey.tr()` 등).
- `translation.dart`의 `AppTranslation extends Translations`(GetX 번역 정의)는 패키지에서 제거한다. (필요 시 원본 키-값 맵을 GetX 비의존 순수 `Map`으로만 노출하는 것은 후속 판단; 기본은 제거.)

트레이드오프: 기존에 내부 `.tr`로 자동 번역되던 호출부(다른 프로젝트)는 이제 완성 문자열을 직접 넘겨야 한다. 표면이 작고(측정 다이얼로그 + card + enum) 우리 앱은 미사용이라 영향 낮음.

## 4. 패키지 최종 구조

```
lib/
├── hc_gui.dart                 # 설정 진입점: initWithNavigatorKey / configure
├── host/
│   └── hc_dialog_host.dart     # HCDialogHost 인터페이스 + HCNavigatorKeyDialogHost
├── component/
│   ├── button/hc_button.dart   # 미사용 RxInt 제거, get import 삭제
│   ├── card/ui_card.dart       # .tr 라벨 → 파라미터화
│   ├── dialog/dialog.dart      # Get.* → HCGui.host.*, Obx/static Rx → StatefulWidget
│   └── setting/                # settings_item의 .obs → ValueNotifier/StatefulWidget
└── utils/
    ├── translation.dart        # GetX Translations 제거
    ├── enum_health_index.dart  # .tr → labelKey 노출
    ├── colors.dart             # 변경 없음
    └── utils.dart              # 변경 없음
```
완료 신호: `pubspec.yaml`에서 `get: ^4.6.5` 제거. `flutter pub get` + `flutter analyze` 통과.

## 5. 소비 앱(iccoli-mobile) 연결

현재 앱은 `ProviderScope` + 순수 `MaterialApp`(navigatorKey 미설정) + 일부 GetX(`Get.deviceLocale`, hcm_gui 다이얼로그)를 혼용. navigatorKey가 없어 현재 `Get.dialog` 경로가 취약.

변경 (3줄):
```dart
final _navKey = GlobalKey<NavigatorState>();      // 추가
// runApp 직전 또는 앱 초기화 시:
HCGui.initWithNavigatorKey(_navKey);              // 추가
MaterialApp(
  navigatorKey: _navKey,                          // 추가
  ...
)
```
`HCDialog.textDialog/showLoading/closeLoading`, `HCButton.textButton` 호출부는 변경 없음. navigatorKey가 붙어 다이얼로그가 현재보다 안정적으로 동작.

## 6. 검증 계획

- hcm_gui 단독: `flutter analyze`로 `get` 잔존 참조 0 확인, `grep -rn "package:get" lib` 결과 없음.
- hcm_gui example 앱(있으면)으로 각 다이얼로그/버튼/카드 렌더 확인.
- iccoli-mobile: ref를 `feat/getx-free`(또는 신규 태그)로 바꿔 `pub get` → 앱 실행 → `HCDialog.textDialog`/`showLoading`/`closeLoading` 동작 확인(Android/iOS).
- 회귀 기준: 시각적 결과/동작이 기존과 동일, 추가로 navigatorKey 미설정 시 명확한 에러 메시지.

## 7. 작업 순서 (요약)

1. `host/hc_dialog_host.dart`, `hc_gui.dart` 추가
2. `dialog.dart`: `Get.*` → `HCGui.host.*`, 날짜피커 → `StatefulWidget`, 내부 `.tr` → 파라미터
3. `hc_button.dart` 미사용 Rx 제거
4. `ui_card.dart` 라벨 파라미터화, `enum_health_index.dart` `labelKey` 노출
5. `translation.dart` GetX Translations 제거
6. `pubspec.yaml`에서 `get` 제거, `pub get` + `analyze`
7. iccoli-mobile에 navigatorKey 3줄 연결 + 동작 검증

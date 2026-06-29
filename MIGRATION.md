# hcm_gui — GetX-free 통합 & 마이그레이션 가이드 (0.1.9 → 0.2.0)

다른 프로젝트에서 `hcm_gui`를 도입/업그레이드할 때 이 문서를 보면 됩니다.

---

## 1. hcm_gui 라이브러리란?

`hcm_gui`는 hconnect 공용 **Flutter UI 컴포넌트 패키지**입니다. (git: `github.com/hconnectdx/hcm_gui`)

| 영역 | 제공 |
|---|---|
| `HCButton` | 공통 버튼 (outline / text / dateRange) |
| `HCDialog` | 공통 다이얼로그 (1버튼 / 2버튼 / 2메시지 / 날짜검색 / 측정 / 로딩) |
| `HCCard` | 건강지표 카드 (ordinal / dotted / stress) |
| `HCSettings` / `SettingsItem` | 설정 리스트 아이템 (텍스트 / 토글) |
| `HCColors` | 공통 색상 팔레트 |
| `HealthIndex` | 건강지표 enum (아이콘/단위/라벨키) |

> 자매 패키지: `hcm_core`(BLE·Dio·Hive, **아직 GetX 사용**), `hcm_healthkit`(헬스 플러그인, GetX 미사용).

---

## 2. 0.2.0에서 무엇을 바꿨나 — GetX 의존 완전 제거

**목표**: 패키지가 특정 상태관리/라우팅 라이브러리(GetX)에 묶이지 않게 해서, 어떤 프로젝트(riverpod + go_router 등)에서도 쓸 수 있게 함.

핵심 원칙 (제어의 역전, IoC):

| GetX가 하던 일 | 0.2.0 방식 |
|---|---|
| **다이얼로그 띄우기/닫기** (`Get.dialog`/`Get.back`) | `HCDialogHost` **추상 클래스로 주입**. 기본 구현은 순수 Flutter(`showDialog`/`Navigator.pop`), 원하면 교체 |
| **반응형 상태** (`.obs`/`Obx`) | 패키지 **내부 `StatefulWidget`** 으로 캡슐화 (외부 노출 X) |
| **번역** (`.tr`/`Translations`) | 패키지는 번역하지 않음. **완성된 문자열을 파라미터로** 받음 |

결과: `lib/` 코드·`pubspec`·resolved 의존성 그래프 모두에서 `get` **0건**.

---

## 3. 셋업 (필수) — 앱 시작 시 1회

0.2.0부터 다이얼로그를 쓰려면 **다이얼로그 호스트를 1회 설정**해야 합니다.

### 3-A. 기본(바닐라) — 대부분의 프로젝트

```dart
import 'package:hcm_gui/hc_gui.dart';

// 1) 전역 navigatorKey 선언
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // 2) hcm_gui에 navigatorKey 등록
  HCGui.initWithNavigatorKey(navigatorKey);

  runApp(MaterialApp(
    navigatorKey: navigatorKey, // 3) 동일 키를 MaterialApp에 연결
    home: const MyHome(),
  ));
}
```

> 이렇게 하면 기존처럼 **context 없이** `HCDialog.textDialog(...)`를 호출할 수 있습니다.

### 3-B. 커스텀 — GetX / go_router 등 자기 라이브러리에 위임

`HCDialogHost`만 구현해서 주입하면 됩니다.

```dart
// 예: GetX 프로젝트에서 기존 동작 그대로 쓰기
class GetXDialogHost implements HCDialogHost {
  @override
  Future<T?> show<T>(Widget dialog,
          {bool barrierDismissible = true, Color? barrierColor}) =>
      Get.dialog<T>(dialog,
          barrierDismissible: barrierDismissible, barrierColor: barrierColor);
  @override
  void dismiss<T>([T? result]) => Get.back<T>(result: result);
  @override
  bool get isOpen => Get.isDialogOpen ?? false;
}

void main() {
  HCGui.configure(dialogHost: GetXDialogHost());
  runApp(GetMaterialApp(home: MyHome()));
}
```

```dart
// 예: go_router / 순수 Navigator 프로젝트 — navigatorKey 그대로 사용
final navigatorKey = GlobalKey<NavigatorState>();
final router = GoRouter(navigatorKey: navigatorKey, routes: [...]);
HCGui.initWithNavigatorKey(navigatorKey); // GoRouter의 navigatorKey 재사용
```

---

## 4. Breaking Changes & 마이그레이션 (0.1.9 → 0.2.0)

### 4-1. 다이얼로그 — 셋업 추가 (위 3장)
이전엔 `GetMaterialApp`이 자동 처리했으나, 이제 `HCGui.init*`/`configure` 호출이 **필수**. 미설정 시 명확한 `StateError`가 발생합니다.

`HCDialog.textDialog / textDialog2Button / textDialog2Msg2Button / dateSearchDialog2Msg2Button / showLoading / closeLoading` 의 **시그니처는 동일** — 셋업만 추가하면 호출부 변경 없음.

### 4-2. `HCDialog.showMeasureLottieDialog` — 텍스트 파라미터 필수

```dart
// before (내부 .tr 사용)
HCDialog.showMeasureLottieDialog();

// after (완성 문자열 전달)
HCDialog.showMeasureLottieDialog(
  title: '측정 중',
  description: '데이터 측정중입니다.\n측정 시간은 30초 가량 소요됩니다.',
);
```

### 4-3. `SettingsItem` — `RxBool` → `bool` + 콜백

```dart
// before
final toggle = false.obs;
SettingsItem(title: '자동 로그인', type: TrailingType.toggle, isToggle: toggle, onTapCallback: () {});
// ... toggle.value 로 외부 관찰

// after
SettingsItem(
  title: '자동 로그인',
  type: TrailingType.toggle,
  isToggle: false,                       // 초기값(bool)
  onToggleChanged: (v) => setState(...),  // 변경 콜백으로 관찰
  onTapCallback: () {},
);
```

### 4-4. `HealthIndex.title` (deprecated) → `labelKey` + 앱에서 번역

```dart
// before — enum이 내부에서 .tr 로 번역된 텍스트 반환
Text(HealthIndex.HeartRate.title); // '심박수'

// after — enum은 키만 반환, 번역은 앱이
Text(HealthIndex.HeartRate.labelKey.tr()); // easy_localization 예시
// 또는 AppLocalizations.of(context).heartRate 등
```

### 4-5. `HCCard` — 라벨/타이틀을 파라미터로

카드 내부에서 더 이상 `.tr`로 번역하지 않습니다. 표시 텍스트는 옵션 파라미터로 전달하세요.

```dart
// after
HCCard.getStressCard(
  context, HealthIndex.Stress, '50',
  title: '스트레스',          // 미전달 시 labelKey가 노출됨
  lowLabel: '낮음', averageLabel: '평균', highLabel: '높음',
);
```

### 4-6. `AppTranslation` — GetX `Translations` 제거, 순수 데이터로

```dart
// before — GetMaterialApp(translations: AppTranslation())
// after — 번역 데이터는 순수 Map으로 보존. 직접 조회하거나 자기 i18n에 주입.
String s = AppTranslation.tr('heart_rate', localeCode: 'ko_KR'); // '심박수'
Map<String, Map<String, String>> data = AppTranslation.keys;     // 자기 라이브러리에 주입
```

### 4-7. `get` 의존 제거
hcm_gui가 더 이상 `get`을 끌고 오지 않습니다. 앱이 hcm_gui를 통해 `get`을 transitive로 받고 있었다면, **pubspec에 `get`을 직접 추가**하세요.

### 변경 없음 (그대로 사용)
- `HCButton.outlineButton / textButton / dateRangeOutlinedButton` — 시그니처 동일 (내부 미사용 Rx만 제거)
- `HCColors` — 동일

---

## 5. 빠른 도입 체크리스트

```
□ pubspec ref를 0.2.0(또는 feat/getx-free 커밋)으로
□ 앱 시작 시 HCGui.initWithNavigatorKey(key) (또는 configure) 호출
□ MaterialApp/GoRouter에 동일 navigatorKey 연결
□ showMeasureLottieDialog 호출부에 title/description 추가
□ SettingsItem 토글: RxBool → bool + onToggleChanged
□ HealthIndex.title → labelKey + 앱 번역
□ HCCard 라벨/타이틀 파라미터 전달
□ AppTranslation 사용처를 tr()/keys 또는 자기 i18n으로 교체
□ (필요 시) get를 앱 pubspec에 직접 추가
□ flutter pub get && flutter analyze (에러 0 확인)
```

---

## 6. 검증 상태 (0.2.0)
- `flutter analyze` 에러 0 (패키지 + example)
- 다이얼로그 런타임 위젯 테스트 통과: `test/dialog_getx_free_test.dart` (textDialog / showLoading·closeLoading / dateSearch)
- 실 적용(InvitesLoop): `HCButton.textButton` 실기기 동작 확인

설계 배경 상세: [`docs/specs/2026-06-29-hcm_gui-getx-free-design.md`](docs/specs/2026-06-29-hcm_gui-getx-free-design.md)

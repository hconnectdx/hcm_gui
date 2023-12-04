## HCM_Gui 소개

헬스커넥트 모바일 개발에 사용되는 Gui 라이브러리 입니다.  
아래의 기능을 지원합니다.
- 버튼
- 여러가지 카드 위젯
- 여러가지 다이얼로그



## 개발 환경 설정
pubspec.yaml > dependencies에 해당 코드를 추가합니다.
```yaml
  hcm_core:
    git:
      url: https://github.com/hconnectdx/hcm_gui.git
      ref: 0.0.1 #(해당하는 버전)
```  
   

# 버튼  

### outlineButton
<img src="readme/outlineButton.png" height="80">

```dart
HCButton.outlineButton("예약취소", () => print('예약취소'))
```

### textButton
<img src="readme/textButton.png" height="80">  

```dart
HCButton.textButton("설문하기", () => print('설문하기'))
```


# 다이얼로그
### textDialog
<img src="readme/textDialog.png" height="160">

```dart
HCDialog.textDialog(msg: "메시지를 입력하세요.", () => print('click!'))
```

### textDialog2button
<img src="readme/textDialog2button.png" height="160">

```dart
HCDialog.textDialog2Button(
        () => print("1"),
        () => print("2"),
        msg: "메세지를 입력하세요")
```

### textDialog2Msg2Button
<img src="readme/textDialog2msg2button.png" height="180">

```dart
HCDialog.textDialog2Msg2Button(
    () => null, 
    () => null,
    mainMsg: "예약을 취소할 경우 자동으로\n결제취소 처리됩니다.",
    subMsg: "정말로 취소하시겠습니까?")
```
# 카드
<img src="readme/ui_card.png" height="580">

```dart
HCCard.getDottedCard(context, HealthIndex.HeartRate, "100"),
HCCard.getDottedCard(context, HealthIndex.BloodPressureRisk, "100"),
HCCard.getOrdinalCard(context, HealthIndex.HeartRate, "92"),
HCCard.getOrdinalCard(context, HealthIndex.BloodPressure, "120/70"),
HCCard.getOrdinalCard(context, HealthIndex.OxygenSaturation, "90"),
HCCard.getOrdinalCard(context, HealthIndex.Temperature, "36.5"),
HCCard.getDottedCard(context, HealthIndex.Stress, "100"),
HCCard.getOrdinalCard(
context, HealthIndex.Activity, "10"), // 일일 활동량으로 변경
HCCard.getDottedCard(context, HealthIndex.BloodPressureRisk, "50"),
```

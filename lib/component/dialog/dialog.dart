import 'package:flutter/material.dart';
import 'package:hcm_gui/component/button/hc_button.dart';
import 'package:hcm_gui/hc_gui.dart';
import 'package:hcm_gui/utils/colors.dart';
import 'package:intl/intl.dart';

class HCDialog {
  static void textDialog(
    Function() onClick, {
    required String msg,
    String buttonText = '확인',
    double msgFontSize = 15.0,
    Color msgColor = HCColors.black25282b,
    Color msgBackgroundColor = HCColors.white,
    double buttonTextSize = 15.0,
    Color buttonTextColor = HCColors.purple484CF9,
    Color buttonBackgroundColor = HCColors.white,
    bool isBoldButtonText = true,
    bool barrierDismissible = true, // 다이얼로그 바깥을 터치했을 때 닫힐지 여부
    bool canPopup = true,  // 안드로이드 백키 시 닫힐지 여부
    Function(bool didPop)? onBackPress
  }) {
    HCGui.dialogHost.show(
      PopScope(
        canPop: canPopup,
        onPopInvoked: (bool didPop) {
         if (onBackPress != null)  {
           onBackPress(didPop);
         }
        },
        child: AlertDialog(
            contentPadding: EdgeInsets.zero,
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10.0))),
            backgroundColor: msgBackgroundColor,
            content: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 30),
                  _buildSingleMsgBody(msg, msgColor: msgColor, msgFontSize: msgFontSize),
                  const SizedBox(height: 39),
                  const Divider(height: 1, color: HCColors.greyE3E3E3),
                  _buildConfirmButton(buttonText, onClick, textColor: buttonTextColor, textFontSize:buttonTextSize, backgroundColor: buttonBackgroundColor )
                ],
              ),
            ),
          ),
        barrierDismissible: barrierDismissible, // 다이얼로그 바깥을 터치해도 닫히지 않도록 설정
      );
  }

  static void textDialog2Button(
    Function() onClick1,
    Function() onClick2, {
    String buttonText1 = "취소",
    String buttonText2 = "확인",
    required String msg,
    double msgFontSize = 15.0,
    Color msgColor = HCColors.black25282b,
    Color msgBackgroundColor = HCColors.white,
    double buttonText1Size = 15.0,
    double buttonText2Size = 15.0,
    Color buttonText1Color = HCColors.purple484CF9,
    Color buttonText1BackgroundColor = HCColors.white,
    Color buttonText2Color = HCColors.purple484CF9,
    Color buttonText2BackgroundColor = HCColors.white,
    bool barrierDismissible = true,   // 다이얼로그 바깥을 터치했을 때 닫힐지 여부
    bool canPopup = true,    // 안드로이드 백키 시 닫힐지 여부
    Function(bool didPop)? onBackPress
  }) {
    HCGui.dialogHost.show(
      PopScope(
        canPop: canPopup,
        onPopInvoked: (bool didPop) {
          if (onBackPress != null)  {
            onBackPress(didPop);
          }
        },
      child: AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        backgroundColor: msgBackgroundColor,
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 30),
              _buildSingleMsgBody(msg, msgColor: msgColor, msgFontSize: msgFontSize),
              const SizedBox(height: 39),
              const Divider(height: 1, color: HCColors.greye6e8f2),
              _build2Button(
                  onClick1,
                  onClick2,
                  text1: buttonText1,
                  text2: buttonText2,
                  text1Size: buttonText1Size,
                  text1Color: buttonText1Color,
                  text1BackgroundColor: buttonText1BackgroundColor,
                  text2Size: buttonText2Size,
                  text2Color: buttonText2Color,
                  text2BackgroundColor: buttonText2BackgroundColor)
             ],
            ),
          ),
        ),
      ),
      barrierDismissible: barrierDismissible,
    );
  }

  static void textDialog2Msg2Button(
      Function() onClick1,
      Function() onClick2, {
      String buttonText1 = "취소",
      String buttonText2 = "확인",
      required String mainMsg,
      required String subMsg,
      double mainMsgFontSize = 15.0,
      Color mainMsgColor = HCColors.black25282b,
      double subMsgFontSize = 15.0,
      Color subMsgColor = HCColors.black25282b,
      Color msgBackgroundColor = HCColors.white,
      double buttonText1Size = 15.0,
      double buttonText2Size = 15.0,
      Color buttonText1Color = HCColors.purple484CF9,
      Color buttonText1BackgroundColor = HCColors.white,
      Color buttonText2Color = HCColors.purple484CF9,
      Color buttonText2BackgroundColor = HCColors.white,
      bool barrierDismissible = true,   // 다이얼로그 바깥을 터치했을 때 닫힐지 여부
      bool canPopup = true,    // 안드로이드 백키 시 닫힐지 여부
    }) {
    HCGui.dialogHost.show(
      AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        backgroundColor: msgBackgroundColor,
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              _buildSingleMsgBody(mainMsg),
              _buildSubMsgBody(subMsg),
              const SizedBox(height: 30),
              const Divider(height: 1, color: HCColors.greye6e8f2),
              _build2Button(
                  onClick1,
                  onClick2,
                  text1: buttonText1,
                  text2: buttonText2,
                  text1Size: buttonText1Size,
                  text1Color: buttonText1Color,
                  text1BackgroundColor: buttonText1BackgroundColor,
                  text2Size: buttonText2Size,
                  text2Color: buttonText2Color,
                  text2BackgroundColor: buttonText2BackgroundColor
              )
            ],
          ),
        ),
      ),
      barrierDismissible:barrierDismissible
    );
  }

  /// Measure Dialog
  ///
  /// [title], [description]은 표시할 (이미 현지화된) 문자열을 직접 전달한다.
  /// 패키지는 번역을 수행하지 않는다.
  static void showMeasureLottieDialog({
    required String title,
    required String description,
  }) {
    HCGui.dialogHost.show(
      AlertDialog(
        insetPadding: const EdgeInsets.all(16),
        contentPadding: const EdgeInsets.only(
            top: 26.0, left: 22.0, right: 22.0, bottom: 57.0),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogTopBar(),
              const SizedBox(height: 54),
              _buildDialogTitleAndDescription(title, description),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  static void dateSearchDialog2Msg2Button(
      BuildContext context,
      Function() onClick1,
      Function(DateTime startDate, DateTime endDate) onClick2,
      {String btnText1 = "취소",
      String btnText2 = "확인",
      required String mainMsg,
      required String subMsg}) {
    HCGui.dialogHost.show(
      _DateSearchDialogContent(
        onCancel: onClick1,
        onConfirm: onClick2,
        btnText1: btnText1,
        btnText2: btnText2,
        mainMsg: mainMsg,
        subMsg: subMsg,
      ),
    );
  }

  /// Measure Dialog Contents
  static Widget _buildDialogTitleAndDescription(String title, String description) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 20.0, color: HCColors.black25282b),
        ),
        SizedBox(height: 21),
        Text(
          description,
          style: TextStyle(
            fontSize: 14.0,
            color: HCColors.black656565,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Top Bar
  static Widget _buildDialogTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "측정",
          style: TextStyle(color: Colors.black, fontSize: 14.0),
        ),
        GestureDetector(
          onTap: () {
            HCGui.dialogHost.dismiss();
          },
          child: const Text(
            '취소',
            style: TextStyle(color: HCColors.colorBlue0054a6, fontSize: 14.0),
          ),
        ),
      ],
    );
  }

  /// Button Type
  static Widget _buildConfirmButton(
      String text,
      Function() onClick,
      {
        Color textColor = HCColors.colorBlue0054a6,
        double textFontSize = 15.0,
        Color backgroundColor = HCColors.backgroundColor,
        bool isTextBold = true
      }) {
      return Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.zero, bottom: Radius.circular(10.0))
        ),
        child:TextButton(
          onPressed: () {
            onClick();
          },
          child: Text(
            text,
            style: TextStyle(fontSize: textFontSize, color:textColor, fontWeight: isTextBold ? FontWeight.bold : FontWeight.normal),
          )
        )
    );
  }

  static bool isValidDateRange(DateTime startDate, DateTime endDate) {
    // 현재 날짜를 포함하여 시간 정보를 제거합니다. (오늘 날짜의 0시 0분 0초로 설정)
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    // 3년 전 날짜를 계산합니다.
    DateTime threeYearsAgo = DateTime(today.year - 3, today.month, today.day);
    // 최대 90일 차이를 설정합니다.
    Duration maxDuration = Duration(days: 90);
    // 시작 날짜가 3년 전 이후인지 확인합니다.
    bool isAfterThreeYearsAgo = startDate.isAfter(threeYearsAgo) ||
        startDate.isAtSameMomentAs(threeYearsAgo);
    // 종료 날짜가 현재 날짜 이전이거나 같은 날인지 확인합니다. (수정됨)
    bool isBeforeOrSameAsToday =
        endDate.isBefore(today) || endDate.isAtSameMomentAs(today);
    // 시작 날짜와 종료 날짜 사이의 차이가 90일 이내인지 확인합니다.
    bool isDurationWithinLimit =
        endDate.difference(startDate).compareTo(maxDuration) <= 0;
    // 모든 조건을 만족하는지 반환합니다.
    return isAfterThreeYearsAgo &&
        isBeforeOrSameAsToday &&
        isDurationWithinLimit;
  }

  static Widget _build2Button(
      Function() onClick1,
      Function() onClick2,
      {
        String text1 = "취소",
        String text2 = "확인",
        Color text1Color = HCColors.purple484CF9,
        Color text1BackgroundColor = HCColors.backgroundColor,
        double text1Size = 15.0,
        bool isText1Bold = true,
        Color text2Color = HCColors.purple484CF9,
        Color text2BackgroundColor = HCColors.backgroundColor,
        double text2Size = 15.0,
        bool isText2Bold = true,
      }) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
              child:Container(
                decoration: BoxDecoration(
                    color: text1BackgroundColor,
                    borderRadius: const BorderRadius.only(topLeft: Radius.zero, topRight: Radius.zero, bottomLeft:Radius.circular(10.0), bottomRight: Radius.zero)
                ),
                child:TextButton(
                  onPressed: () {
                    onClick1();
                  },
                  child: Text(
                    text1,
                    style: TextStyle(
                        color: text1Color,
                        fontSize: text1Size,
                        fontWeight: isText1Bold ? FontWeight.bold : FontWeight.normal),
                  )
              ),
            )
          ),
          Container(
            color: HCColors.grey9BA1AB,
            height: 47,
            width: 1,
          ),
          Expanded(
            child: Container(
                decoration: BoxDecoration(
                  color: text2BackgroundColor,
                  borderRadius: const BorderRadius.only(topLeft: Radius.zero, topRight: Radius.zero, bottomLeft:Radius.zero, bottomRight: Radius.circular(10.0))
                ),
                child:TextButton(
                  onPressed: () {
                    onClick2();
                  },
                  child: Text(
                    text2,
                    style: TextStyle(
                        color: text2Color,
                        fontSize: text2Size,
                        fontWeight: isText2Bold ? FontWeight.bold : FontWeight.normal),
                  )
              )
            ),
          ),
        ],
    );
  }

  /// ButtonType End

  /// Body Type
  static Widget _buildSingleMsgBody(
      String msg,
      {
        Color msgColor = HCColors.black25282b,
        double msgFontSize = 15.0,
        bool isBold = true
      }) {
    return Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Text(
            msg,
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: msgFontSize,
                height: 1.3,
                letterSpacing: -0.45,
                color: msgColor,
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal),
          ),
        ],
      );
  }

  static Widget _buildSubMsgBody(String msg) {
    return Column(
      children: [
        // Container(height: 16),
        Text(
          msg,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              letterSpacing: -0.42,
              color: HCColors.grey77797E,
              fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  /**
   * callback 안에 원하는 로직을 넣고,
   * 마무리로 closeLoading()을 호출하면 됩니다.
   */
  static void showLoading({
    Function()? callback,
    bool isBarrier = true,
  }) {
    HCGui.dialogHost.show(
      Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: isBarrier, // 다이얼로그 바깥을 터치해도 닫히지 않도록 설정
      barrierColor: Colors.black.withOpacity(0.5), // 모달 배경을 투명하게 설정
    );
    callback?.call();
  }

  static void closeLoading({Function()? callback}) {
    if (HCGui.dialogHost.isOpen) {
      HCGui.dialogHost.dismiss(); // 다이얼로그가 열려있다면 닫기
      callback?.call();
    }
  }
}

/// 날짜 검색 다이얼로그 본문.
///
/// 기존에는 [HCDialog]의 static `Rx` 필드 + `Obx`로 상태를 관리했으나,
/// GetX 의존을 제거하면서 self-contained [StatefulWidget]으로 캡슐화했다.
/// (부수 효과: 다이얼로그를 다시 열 때 이전 선택이 남던 잠재 버그도 해소)
class _DateSearchDialogContent extends StatefulWidget {
  final VoidCallback onCancel;
  final void Function(DateTime startDate, DateTime endDate) onConfirm;
  final String btnText1;
  final String btnText2;
  final String mainMsg;
  final String subMsg;

  const _DateSearchDialogContent({
    required this.onCancel,
    required this.onConfirm,
    required this.btnText1,
    required this.btnText2,
    required this.mainMsg,
    required this.subMsg,
  });

  @override
  State<_DateSearchDialogContent> createState() =>
      _DateSearchDialogContentState();
}

class _DateSearchDialogContentState extends State<_DateSearchDialogContent> {
  int _selectedButtonIndex = 999;
  DateTime _startDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _endDate = DateTime.now();
  int _selectSearch = 0;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      contentPadding: EdgeInsets.zero,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0))),
      content: SizedBox(
        width: double.maxFinite,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 16, 0, 0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildSingleMsgBody(widget.mainMsg),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: _buildWarpButtonBody(),
              ),
              const SizedBox(height: 10),
              const Divider(
                  height: 1,
                  thickness: 1,
                  indent: 21,
                  endIndent: 21,
                  color: HCColors.grey9BA1AB),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: _buildDateBody(),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 16, right: 16),
                child: _buildDateSearchSubMsgBody(widget.subMsg),
              ),
              const SizedBox(height: 20),
              const Divider(height: 1, thickness: 1, color: HCColors.grey9BA1AB),
              _build2SearchDateButton(),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildSingleMsgBody(String msg) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Text(
          msg,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 15.0,
              height: 1.3,
              letterSpacing: -0.45,
              color: HCColors.black25282b,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildWarpButtonBody() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            HCButton.dateRangeOutlinedButton(
                title: '오늘',
                onPressed: () => setState(() {
                      _selectedButtonIndex = 0;
                      _selectSearch = 1;
                      _startDate = DateTime.now();
                      _endDate = DateTime.now();
                    }),
                isSelected: _selectedButtonIndex == 0),
            HCButton.dateRangeOutlinedButton(
                title: '7일',
                onPressed: () => setState(() {
                      _selectedButtonIndex = 1;
                      _selectSearch = 1;
                      _startDate = DateTime.now().subtract(const Duration(days: 7));
                      _endDate = DateTime.now();
                    }),
                isSelected: _selectedButtonIndex == 1),
            HCButton.dateRangeOutlinedButton(
                title: '30일',
                onPressed: () => setState(() {
                      _selectedButtonIndex = 2;
                      _selectSearch = 1;
                      _startDate = DateTime.now().subtract(const Duration(days: 30));
                      _endDate = DateTime.now();
                    }),
                isSelected: _selectedButtonIndex == 2),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            HCButton.dateRangeOutlinedButton(
                title: '이번달',
                onPressed: () => setState(() {
                      _selectedButtonIndex = 3;
                      _selectSearch = 1;
                      DateTime now = DateTime.now();
                      _startDate = DateTime(now.year, now.month, 1);
                      _endDate = DateTime(now.year, now.month + 1, 0);
                    }),
                isSelected: _selectedButtonIndex == 3),
            HCButton.dateRangeOutlinedButton(
                title: '60일',
                onPressed: () => setState(() {
                      _selectedButtonIndex = 4;
                      _selectSearch = 1;
                      _startDate = DateTime.now().subtract(const Duration(days: 60));
                      _endDate = DateTime.now();
                    }),
                isSelected: _selectedButtonIndex == 4),
            HCButton.dateRangeOutlinedButton(
                title: '90일',
                onPressed: () => setState(() {
                      _selectedButtonIndex = 5;
                      _selectSearch = 1;
                      _startDate = DateTime.now().subtract(const Duration(days: 90));
                      _endDate = DateTime.now();
                    }),
                isSelected: _selectedButtonIndex == 5),
          ],
        ),
      ],
    );
  }

  Future<void> _selectDate(bool isStart) async {
    setState(() {
      _selectSearch = 0;
      _selectedButtonIndex = 999;
    });
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != (isStart ? _startDate : _endDate)) {
      setState(() {
        if (isStart) {
          if (HCDialog.isValidDateRange(picked, _endDate)) {
            _startDate = picked;
          } else {
            _selectSearch = 2;
          }
        } else {
          if (HCDialog.isValidDateRange(_startDate, picked)) {
            _endDate = picked;
          } else {
            _selectSearch = 2;
          }
        }
      });
    }
  }

  Widget _buildDateBody() {
    final formatter = DateFormat('yyyy.MM.dd.');
    Color searchSettingColor;
    if (_selectSearch == 0) {
      searchSettingColor = HCColors.purple474BF9;
    } else if (_selectSearch == 1) {
      searchSettingColor = HCColors.grey9BA1AB;
    } else if (_selectSearch == 2) {
      searchSettingColor = HCColors.redD55252;
    } else {
      searchSettingColor = HCColors.grey9BA1AB;
    }
    return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: searchSettingColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => _selectDate(true),
              child: Text(formatter.format(_startDate),
                  style: TextStyle(fontSize: 13, color: HCColors.black0a0a0a)),
            ),
            Text(' - '),
            TextButton(
              onPressed: () => _selectDate(false),
              child: Text(formatter.format(_endDate),
                  style: TextStyle(fontSize: 13, color: HCColors.black0a0a0a)),
            ),
          ],
        ));
  }

  Widget _buildDateSearchSubMsgBody(String msg) {
    Color textColor;
    if (_selectSearch == 2) {
      textColor = HCColors.redD55252;
    } else {
      textColor = HCColors.grey77797E;
    }
    return Column(
      children: [
        Text(
          msg,
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 13,
              height: 1.5,
              letterSpacing: -0.42,
              color: textColor,
              fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  Widget _build2SearchDateButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: TextButton(
              onPressed: () => widget.onCancel(),
              child: Text(
                widget.btnText1,
                style: const TextStyle(
                    color: HCColors.purple484CF9,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              )),
        ),
        Container(
          color: HCColors.grey9BA1AB,
          height: 47,
          width: 1,
        ),
        Expanded(
          child: TextButton(
              onPressed: () => widget.onConfirm(_startDate, _endDate),
              child: Text(
                widget.btnText2,
                style: const TextStyle(
                    color: HCColors.purple484CF9,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              )),
        ),
      ],
    );
  }
}

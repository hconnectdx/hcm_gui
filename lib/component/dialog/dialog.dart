import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/component/button/hc_button.dart';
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
    Get.dialog(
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
    Get.dialog(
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
    Get.dialog(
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
  static void showMeasureLottieDialog() {
    Get.dialog(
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
              _buildDialogTitleAndDescription(),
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
    Get.dialog(
      AlertDialog(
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
                _buildSingleMsgBody(mainMsg),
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
                    // 시작 부분의 여백
                    endIndent: 21,
                    color: HCColors.grey9BA1AB),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: _buildDateBody(context),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: _buildDateSearchSubMsgBody(subMsg),
                ),
                const SizedBox(height: 20),
                const Divider(
                    height: 1, thickness: 1, color: HCColors.grey9BA1AB),
                _build2SearchDateButton(onClick1, onClick2,
                    text1: btnText1, text2: btnText2)
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Measure Dialog Contents
  static Widget _buildDialogTitleAndDescription() {
    return Column(
      children: [
        Text(
          "measuring".tr,
          style: TextStyle(fontSize: 20.0, color: HCColors.black25282b),
        ),
        SizedBox(height: 21),
        Text(
          "msg_data_measuring".tr,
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
            Get.back();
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

  static RxInt selectedButtonIndex = 999.obs;
  static Rx<DateTime> startDate =
      DateTime.now().subtract(Duration(days: 30)).obs;
  static Rx<DateTime> endDate = DateTime.now().obs;
  static RxInt selectSearch = 0.obs;

  static Widget _buildWarpButtonBody() {
    return Obx(() {
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              HCButton.dateRangeOutlinedButton(
                  title: '오늘',
                  onPressed: () {
                    selectedButtonIndex.value = 0;
                    selectSearch.value = 1;
                    startDate.value = DateTime.now();
                    endDate.value = DateTime.now();
                  },
                  isSelected: selectedButtonIndex.value == 0),
              HCButton.dateRangeOutlinedButton(
                  title: '7일',
                  onPressed: () {
                    selectedButtonIndex.value = 1;
                    selectSearch.value = 1;
                    startDate.value =
                        DateTime.now().subtract(Duration(days: 7));
                    endDate.value = DateTime.now();
                  },
                  isSelected: selectedButtonIndex.value == 1),
              HCButton.dateRangeOutlinedButton(
                  title: '30일',
                  onPressed: () {
                    selectedButtonIndex.value = 2;
                    selectSearch.value = 1;
                    startDate.value =
                        DateTime.now().subtract(Duration(days: 30));
                    endDate.value = DateTime.now();
                  },
                  isSelected: selectedButtonIndex.value == 2),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              HCButton.dateRangeOutlinedButton(
                  title: '이번달',
                  onPressed: () {
                    selectedButtonIndex.value = 3;
                    selectSearch.value = 1;
                    // 현재 날짜
                    DateTime now = DateTime.now();
                    // 현재 월의 첫 날
                    DateTime startDate2 = DateTime(now.year, now.month, 1);
                    // 현재 월의 마지막 날을 계산하기 위해 다음 달의 첫 날에서 하루를 빼줍니다.
                    DateTime endDate2 = DateTime(now.year, now.month + 1, 0);
                    startDate.value = startDate2;
                    endDate.value = endDate2;
                  },
                  isSelected: selectedButtonIndex.value == 3),
              HCButton.dateRangeOutlinedButton(
                  title: '60일',
                  onPressed: () {
                    selectedButtonIndex.value = 4;
                    selectSearch.value = 1;
                    startDate.value =
                        DateTime.now().subtract(Duration(days: 60));
                    endDate.value = DateTime.now();
                  },
                  isSelected: selectedButtonIndex.value == 4),
              HCButton.dateRangeOutlinedButton(
                  title: '90일',
                  onPressed: () {
                    selectedButtonIndex.value = 5;
                    selectSearch.value = 1;
                    startDate.value =
                        DateTime.now().subtract(Duration(days: 90));
                    endDate.value = DateTime.now();
                  },
                  isSelected: selectedButtonIndex.value == 5),
            ],
          ),
        ],
      );
    });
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

  static Future<void> _selectDate(BuildContext context, bool isStart) async {
    selectSearch.value = 0;
    selectedButtonIndex.value = 999;
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? startDate.value : endDate.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null &&
        picked != (isStart ? startDate.value : endDate.value)) {
      if (isStart) {
        if (isValidDateRange(picked, endDate.value)) {
          startDate.value = picked;
        } else {
          selectSearch.value = 2;
        }
      } else {
        if (isValidDateRange(startDate.value, picked)) {
          endDate.value = picked;
        } else {
          selectSearch.value = 2;
        }
      }
    }
  }

  static Widget _buildDateBody(BuildContext context) {
    final formatter = DateFormat('yyyy.MM.dd.');
    return Obx(() {
      Color searchSettingColor;
      if (selectSearch.value == 0) {
        searchSettingColor = HCColors.purple474BF9;
      } else if (selectSearch.value == 1) {
        searchSettingColor = HCColors.grey9BA1AB;
      } else if (selectSearch.value == 2) {
        searchSettingColor = HCColors.redD55252;
      } else {
        searchSettingColor = HCColors.grey9BA1AB;
      }
      return Container(
          // padding: EdgeInsets.all(0),
          decoration: BoxDecoration(
            // color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: searchSettingColor, // 테두리 색상을 보라색으로 설정
              width: 1, // 테두리 두께를 2로 설정
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () => _selectDate(context, true),
                child: Text(formatter.format(startDate.value),
                    style:
                        TextStyle(fontSize: 13, color: HCColors.black0a0a0a)),
              ),
              Text(' - '),
              TextButton(
                onPressed: () => _selectDate(context, false),
                child: Text(formatter.format(endDate.value),
                    style:
                        TextStyle(fontSize: 13, color: HCColors.black0a0a0a)),
              ),
            ],
          ));
    });
  }

  static Widget _buildDateSearchSubMsgBody(String msg) {
    return Obx(() {
      Color textColor;
      if (selectSearch.value == 2) {
        textColor = HCColors.redD55252;
      } else {
        textColor = HCColors.grey77797E;
      }
      return Column(
        children: [
          // Container(height: 16),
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
    });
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

    // return TextButton(
    //   onPressed: () {
    //     Get.back();
    //     Future.delayed(
    //       const Duration(milliseconds: 100),
    //       () {},
    //     );
    //   },
    //   child: Row(
    //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    //     children: [
    //       GestureDetector(
    //         onTap: onClick1,
    //         child: Text(
    //           text1,
    //           style: const TextStyle(
    //               fontSize: 15.0, color: HCColors.colorBlue0054a6),
    //         ),
    //       ),
    //       GestureDetector(
    //         onTap: onClick2,
    //         child: Text(
    //           text2,
    //           style: const TextStyle(
    //               fontSize: 15.0, color: HCColors.colorBlue0054a6),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }

  static Widget _build2SearchDateButton(Function() onClick1,
      Function(DateTime startDate, DateTime endDate) onClick2,
      {String text1 = "취소", String text2 = "확인"}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: TextButton(
              onPressed: () {
                onClick1();
              },
              child: Text(
                text1,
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
              onPressed: () {
                var formatter = DateFormat('yyyyMMdd');
                onClick2(startDate.value, endDate.value);
              },
              child: Text(
                text2,
                style: const TextStyle(
                    color: HCColors.purple484CF9,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              )),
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
    Get.dialog(
      Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: isBarrier, // 다이얼로그 바깥을 터치해도 닫히지 않도록 설정
      barrierColor: Colors.black.withOpacity(0.5), // 모달 배경을 투명하게 설정
    );
    callback?.call();
  }

  static void closeLoading({Function()? callback}) {
    if (Get.isDialogOpen == true) {
      Get.back(); // 다이얼로그가 열려있다면 닫기
      callback?.call();
    }
  }
}

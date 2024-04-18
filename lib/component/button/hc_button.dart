import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/utils/colors.dart';

class HCButton {
  static Widget outlineButton(
    String text,
    Function() onPressed, {
    Color color = HCColors.blue0054a6,
    bool isEnable = true,
    double width = 158.0,
    double height = 56.0,
    double radius = 16.0,
    double borderWidth = 2.0,
    double fontSize = 17.0,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
                enableFeedback: isEnable,
                surfaceTintColor: isEnable ? color : HCColors.colorGreye6e8f2,
                backgroundColor:
                    isEnable ? Colors.transparent : HCColors.greye0e0e0,
                side: BorderSide(
                    color: isEnable ? color : HCColors.greye0e0e0,
                    width: borderWidth),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(radius)))
            .copyWith(
          overlayColor: MaterialStateProperty.resolveWith<Color?>(
            (states) {
              if (states.contains(MaterialState.pressed)) {
                return Colors.black.withOpacity(0.1); // 눌렸을 때의 오버레이 색상
              }
              return null; // 기본 상태일 때 색상
            },
          ),
        ),
        onPressed: isEnable ? onPressed : null,
        child: Text(
          text,
          style: TextStyle(
              fontSize: fontSize,
              color: isEnable ? color : HCColors.grey73787e,
              fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  static Widget textButton(
    String text,
    Function() onPressed, {
    Color color = HCColors.blue0054a6,
    Color fontColor = Colors.white,
    bool isEnable = true,
    double width = 158,
    double height = 56,
    double radius = 16.0,
    double fontSize = 17.0,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
          style: TextButton.styleFrom(
            enableFeedback: isEnable,
            surfaceTintColor: isEnable ? color : HCColors.colorGreye6e8f2,
            backgroundColor: isEnable ? color : HCColors.greye0e0e0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius)),
          ).copyWith(
            overlayColor: MaterialStateProperty.resolveWith<Color?>(
              (states) {
                if (states.contains(MaterialState.pressed)) {
                  return Colors.black.withOpacity(0.2); // 눌렸을 때의 오버레이 색상
                }
                return null; // 기본 상태일 때 색상
              },
            ),
          ),
          onPressed: isEnable ? onPressed : null,
          child: Text(
            text,
            style: TextStyle(
                fontSize: fontSize,
                color: isEnable ? fontColor : HCColors.grey73787e,
                fontWeight: FontWeight.bold),
          )),
    );
  }

  static RxInt selectedButtonIndex = 0.obs;

  static OutlinedButton dateRangeOutlinedButton({
    required String title,
    required VoidCallback onPressed,
    required bool isSelected,
  }) {
    // 버튼 스타일을 조건에 따라 변경
    Color borderColor =
        isSelected ? HCColors.purple474BF9 : HCColors.grey9BA1AB;
    Color textColor = isSelected ? HCColors.purple474BF9 : HCColors.grey9BA1AB;

    return OutlinedButton(
      child: Text(title), // 버튼 텍스트
      style: ButtonStyle(
        // 전경색 설정 (텍스트 색상)
        foregroundColor: MaterialStateProperty.all<Color>(textColor),
        // 배경색 설정
        backgroundColor: MaterialStateProperty.all<Color>(Colors.transparent),
        // 테두리 설정
        side: MaterialStateProperty.all<BorderSide>(
          BorderSide(color: borderColor, width: 1),
        ),
        // 모서리 둥글기 설정
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
        ),
        // 텍스트 스타일 설정
        textStyle: MaterialStateProperty.all<TextStyle>(
          TextStyle(fontSize: 14),
        ),
        // 내부 패딩 설정
        padding: MaterialStateProperty.all<EdgeInsets>(
          EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        ),
      ),
      onPressed: onPressed, // 인자로 받은 클릭 이벤트 콜백 함수
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hcm_gui/utils/colors.dart';

class HCButton {
  static Widget outlineButton(
    String text,
    Function() onPressed, {
    Color color = HCColors.blue0054a6,
    Color fontColor = HCColors.blue0054a6,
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
            side: BorderSide(color: color, width: borderWidth),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius))),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
              fontSize: fontSize,
              color: fontColor,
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
            surfaceTintColor: color,
            backgroundColor: color,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radius)),
          ).copyWith(
            overlayColor: MaterialStateProperty.resolveWith<Color?>(
              (states) {
                if (states.contains(MaterialState.pressed)) {
                  return Colors.black.withOpacity(0.1); // 눌렸을 때의 오버레이 색상
                }
                return null; // 기본 상태일 때 색상
              },
            ),
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: TextStyle(
                fontSize: fontSize,
                color: fontColor,
                fontWeight: FontWeight.bold),
          )),
    );
  }
}

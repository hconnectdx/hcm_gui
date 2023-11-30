import 'package:flutter/material.dart';
import 'package:hcm_gui/utils/colors.dart';

class HCButton {
  static Widget outlineButton(
    String text,
    Function() onPressed, {
    Color color = HCColors.blue0054a6,
    double width = 158,
    double height = 56,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
            side: BorderSide(color: color, width: 2),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16))),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
              fontSize: 17, color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  static Widget textButton(
    String text,
    Function() onPressed, {
    Color color = HCColors.blue0054a6,
    double width = 158,
    double height = 56,
  }) {
    return SizedBox(
      width: width,
      height: height,
      child: TextButton(
          style: TextButton.styleFrom(
              backgroundColor: color,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16))),
          onPressed: onPressed,
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 17, color: Colors.white, fontWeight: FontWeight.bold),
          )),
    );
  }
}

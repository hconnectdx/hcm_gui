import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/utils/colors.dart';

class HCDialog {
  static void textDialog(
    Function() onClick, {
    required String msg,
  }) {
    Get.dialog(
      AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 30),
              _buildSingleMsgBody(msg),
              const SizedBox(height: 39),
              const Divider(height: 1, color: HCColors.greyE3E3E3),
              _buildConfirmButton("확인", onClick)
            ],
          ),
        ),
      ),
    );
  }

  static void textDialog2Button(
    Function() onClick1,
    Function() onClick2, {
    required String text1,
    required String text2,
    required String msg,
  }) {
    Get.dialog(
      AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 30),
              _buildSingleMsgBody(msg),
              const SizedBox(height: 39),
              const Divider(height: 1, color: HCColors.greye6e8f2),
              _build2Button(onClick1, onClick2)
            ],
          ),
        ),
      ),
    );
  }

  static void textDialog2Msg2Button(Function() onClick1, Function() onClick2,
      {String btnText1 = "취소",
      String btnText2 = "확인",
      required String mainMsg,
      required String subMsg}) {
    Get.dialog(
      AlertDialog(
        contentPadding: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0))),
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
              _build2Button(onClick1, onClick2)
            ],
          ),
        ),
      ),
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
  static Widget _buildConfirmButton(String text, Function() onClick) {
    return TextButton(
      onPressed: () {
        onClick();
      },
      child: Text(
        text,
        style: const TextStyle(fontSize: 15.0, color: HCColors.colorBlue0054a6),
      ),
    );
  }

  static Widget _build2Button(Function() onClick1, Function() onClick2,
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
                    color: HCColors.colorBlue0054a6,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              )),
        ),
        Container(
          color: HCColors.greye6e8f2,
          height: 47,
          width: 1,
        ),
        Expanded(
          child: TextButton(
              onPressed: () {
                onClick2();
              },
              child: Text(
                text2,
                style: const TextStyle(
                    color: HCColors.colorBlue0054a6,
                    fontSize: 15,
                    fontWeight: FontWeight.bold),
              )),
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

  /// ButtonType End

  /// Body Type
  static Widget _buildSingleMsgBody(String msg) {
    return Column(
      children: [
        Container(height: 24),
        Text(
          msg,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 15,
              height: 1.3,
              letterSpacing: -0.45,
              color: HCColors.black25282b,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  static Widget _buildSubMsgBody(String msg) {
    return Column(
      children: [
        Container(height: 16),
        Text(
          msg,
          textAlign: TextAlign.center,
          style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              letterSpacing: -0.42,
              color: HCColors.black25282b,
              fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  /// Body Type End
}

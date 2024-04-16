import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/component/button/hc_button.dart';

class ButtonView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 15),
            HCButton.outlineButton("예약취소", () => print('예약취소')),
            SizedBox(height: 15),
            HCButton.textButton(
                fontColor: Colors.black, "설문하기", () => print('설문하기')),
          ],
        ),
      ),
    );
  }
}

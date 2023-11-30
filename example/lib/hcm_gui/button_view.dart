import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/component/button/hc_button.dart';

class ButtonView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HCButton.outlineButton("예약취소", () => print('예약취소')),
            HCButton.textButton("설문하기", () => print('설문하기'))
          ],
        ),
      ),
    );
  }
}

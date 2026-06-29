import 'package:flutter/material.dart';
import 'package:hcm_gui/component/button/hc_button.dart';

class ButtonView extends StatelessWidget {
  const ButtonView({super.key});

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
            HCButton.outlineButton(
                isEnable: false, "예약취소", () => print('예약취소')),
            SizedBox(height: 15),
            HCButton.textButton(isEnable: true, "설문하기", () => print('설문하기')),
          ],
        ),
      ),
    );
  }
}

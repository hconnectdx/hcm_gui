import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/utils/translation.dart';
import 'package:hcm_gui_example/hcm_gui/button_view.dart';
import 'package:hcm_gui_example/hcm_gui/card_view.dart';
import 'package:hcm_gui_example/hcm_gui/dialog_view.dart';
import 'package:hcm_gui_example/hcm_gui/setting_view.dart';

void main() {
  Locale deviceLocale = ui.window.locale;

  runApp(GetMaterialApp(
    translations: AppTranslation(),
    locale: deviceLocale,
    theme: ThemeData(
      fontFamily: 'SpoqaHanSans',
    ),
    home: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
                onPressed: () {
                  Get.to(CardView());
                },
                child: Text('카드위젯 테스트')),
            OutlinedButton(
                onPressed: () {
                  Get.to(ButtonView());
                },
                child: Text('버튼 테스트')),
            OutlinedButton(
                onPressed: () {
                  Get.to(DialogView());
                },
                child: Text('다이어로그 테스트')),
            OutlinedButton(
                onPressed: () {
                  Get.to(SettingsItem(title: '설정1', type: TrailingType.text, onTapCallback: (){

                  }
                  ));
                },
                child: Text('setting 테스트')),
          ],
        ),
      ),
    );
  }
}

// HcmCoreUI.getBloodSugarRiskCard(context, "45"),
// HcmCoreUI.getBloodPressureRiskCard(context, "34"),
// HcmCoreUI.getStressCard(context, "50"),
// HcmCoreUI.getOrdinalCard(context, HealthIndex.BloodPressure, "50"),

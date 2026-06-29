import 'package:flutter/material.dart';
import 'package:hcm_gui/component/card/ui_card.dart';
import 'package:hcm_gui/utils/enum_health_index.dart';

class CardView extends StatelessWidget {
  const CardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HCCard.getDottedCard(context, HealthIndex.HeartRate, "100"),
            HCCard.getDottedCard(context, HealthIndex.BloodPressureRisk, "100"),
            HCCard.getOrdinalCard(context, HealthIndex.HeartRate, "92"),
            HCCard.getOrdinalCard(context, HealthIndex.BloodPressure, "120/70"),
            HCCard.getOrdinalCard(context, HealthIndex.OxygenSaturation, "90"),
            HCCard.getOrdinalCard(context, HealthIndex.Temperature, "36.5"),
            HCCard.getDottedCard(context, HealthIndex.Stress, "100"),
            HCCard.getOrdinalCard(
                context, HealthIndex.Activity, "10"), // 일일 활동량으로 변경
            HCCard.getDottedCard(context, HealthIndex.BloodPressureRisk, "50"),
            // 혈당 없음
            // 걸음 수 없음
            // 수면점수 없음
            // 식사 없음
            // 식사 다이어리 없음
            // HCComponentGraphBar.getBar()
          ],
        ),
      ),
    );
  }
}

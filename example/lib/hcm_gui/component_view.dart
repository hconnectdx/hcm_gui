import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hcm_gui/component/card/ui_card.dart';
import 'package:hcm_gui/utils/enum_health_index.dart';

class CardView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            HCComponentCard.getDottedCard(
                context, HealthIndex.HeartRate, "100"),
            HCComponentCard.getDottedCard(context, HealthIndex.Stress, "100"),
            HCComponentCard.getDottedCard(
                context, HealthIndex.BloodPressureRisk, "100"),
            HCComponentCard.getDottedCard(
                context, HealthIndex.OxygenSaturation, "100"),
            // HCComponentGraphBar.getBar()
          ],
        ),
      ),
    );
  }
}

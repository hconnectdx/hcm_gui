import 'package:flutter/material.dart';
import 'package:hcm_gui/component/setting/settings_item.dart';

class HCSettings extends StatelessWidget {
  final List<SettingsItem> items;
  HCSettings({required this.items});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (c, index) => items[index],
      separatorBuilder: (c, index) => const Divider(),
      itemCount: items.length,
    );
  }
}

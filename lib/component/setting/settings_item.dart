import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

enum TrailingType { text, toggle, none }

class SettingsItem extends StatefulWidget {
  final String? iconPath;
  final String title;
  final TrailingType type;
  final String tailText;
  final bool isNew;
  RxBool isToggle; // RxBool 타입으로 선언
  final Color color;
  final Function() onTapCallback;

  SettingsItem({
    this.iconPath,
    this.tailText = "",
    this.isNew = false,
    RxBool? isToggle, // 생성자에서 RxBool 타입을 받음
    this.color = const Color(0xff5653ff),
    required this.title,
    required this.type,
    required this.onTapCallback,
  }) : isToggle = isToggle ?? false.obs; // 생성자 본문에서 조건부 초기화;

  @override
  _SettingsItemState createState() => _SettingsItemState();
}

class _SettingsItemState extends State<SettingsItem> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: _getIcon(widget.iconPath),
      title: Row(
        children: [
          Text(widget.title),
          Container(width: 4),
          widget.isNew
              ? SvgPicture.asset(
            'assets/img/icon_small_new.svg',
            package: 'hcm_gui',
          )
              : SizedBox.shrink(),
        ],
      ),
      trailing: _getTrailing(widget.type, text: widget.tailText),
      onTap: () {
        if (widget.type == TrailingType.toggle) {
          widget.isToggle.value = !widget.isToggle.value; // RxBool 상태 업데이트
        }
        widget.onTapCallback();
      },
    );
  }

  Widget? _getTrailing(TrailingType type, {String text = ""}) {
    switch (type) {
      case TrailingType.text:
        return Text(
          text,
          style: const TextStyle(fontSize: 15.0),
        );
      case TrailingType.toggle:
        return Obx(() => Switch(
            value: widget.isToggle.value,
            activeTrackColor: widget.color,
            inactiveTrackColor: Color(0xffe6e8f2),
            thumbColor: MaterialStateProperty.all(Colors.white),
            onChanged: (bool newValue) {
              widget.isToggle.value = newValue;
              widget.onTapCallback();
            }));
      case TrailingType.none:
      default:
        return SizedBox.shrink();
    }
  }

  SvgPicture? _getIcon(String? path) {
    if (path == null) {
      return null;
    } else {
      return SvgPicture.asset(path);
    }
  }
}

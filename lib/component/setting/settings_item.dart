import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum TrailingType { text, toggle, none }

class SettingsItem extends StatefulWidget {
  final String? iconPath;
  final String title;
  final TrailingType type;
  final String tailText;
  final bool isNew;
  final Color color;
  final Function() onTapCallback;
  SettingsItem({
    this.iconPath,
    this.tailText = "",
    this.isNew = false,
    this.color = const Color(0xff5653ff),
    required this.title,
    required this.type,
    required this.onTapCallback,
  });

  @override
  State<SettingsItem> createState() => _SettingsItemState();
}

class _SettingsItemState extends State<SettingsItem> {
  bool isToggle = false;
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
          setState(() {
            isToggle = !isToggle;
          });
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
        return Switch(
            value: isToggle,
            activeTrackColor: widget.color,
            inactiveTrackColor: Color(0xffe6e8f2),
            thumbColor: MaterialStateProperty.all(Colors.white),
            onChanged: (bool newValue) {
              setState(() {
                isToggle = newValue;
              });
            });
      case TrailingType.none:
      default:
        return null;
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

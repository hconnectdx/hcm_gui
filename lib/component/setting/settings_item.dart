import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum TrailingType { text, toggle, none }

class SettingsItem extends StatefulWidget {
  final String? iconPath;
  final String title;
  final TrailingType type;
  final String tailText;
  final bool isNew;

  /// 토글 초기값. (이전 버전의 `RxBool isToggle`를 대체)
  final bool isToggle;

  /// 토글 값이 바뀔 때 호출된다. 상태 관찰은 이 콜백으로 대체한다.
  final ValueChanged<bool>? onToggleChanged;

  final Color color;
  final Function() onTapCallback;

  const SettingsItem({
    super.key,
    this.iconPath,
    this.tailText = "",
    this.isNew = false,
    this.isToggle = false,
    this.onToggleChanged,
    this.color = const Color(0xff5653ff),
    required this.title,
    required this.type,
    required this.onTapCallback,
  });

  @override
  State<SettingsItem> createState() => _SettingsItemState();
}

class _SettingsItemState extends State<SettingsItem> {
  late bool _isToggle = widget.isToggle;

  @override
  void didUpdateWidget(SettingsItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isToggle != widget.isToggle) {
      _isToggle = widget.isToggle;
    }
  }

  void _setToggle(bool value) {
    setState(() => _isToggle = value);
    widget.onToggleChanged?.call(value);
  }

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
          _setToggle(!_isToggle);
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
            value: _isToggle,
            activeTrackColor: widget.color,
            inactiveTrackColor: Color(0xffe6e8f2),
            thumbColor: MaterialStateProperty.all(Colors.white),
            onChanged: (bool newValue) {
              _setToggle(newValue);
              widget.onTapCallback();
            });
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

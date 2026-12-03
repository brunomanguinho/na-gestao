import 'package:flutter/material.dart';

class UserOption extends StatelessWidget {
  const UserOption({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.badge,
    this.color,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final int? badge;
  final Color? color;

  Color get _color => color ?? Colors.blueGrey;

  Color get _bgColor => _color is MaterialColor
      ? (_color as MaterialColor).shade100
      : _color.withValues(alpha: 0.15);

  Color get _fgColor => _color is MaterialColor
      ? (_color as MaterialColor).shade800
      : HSLColor.fromColor(_color).withLightness(0.3).toColor();

  Widget get _icon => icon != null
      ? Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _bgColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: _fgColor),
        )
      : SizedBox.shrink();

  Widget get _badge => badge != null
      ? Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: _bgColor,
            borderRadius: BorderRadius.circular(90),
          ),
          child: Text(
            badge.toString(),
            style: TextStyle(fontWeight: FontWeight.bold, color: _fgColor),
          ),
        )
      : SizedBox.shrink();

  List<Widget> get _cardInfo => [
    Text(title),
    if (subtitle != null) ...[
      SizedBox(height: 8),
      Text(subtitle!, style: TextStyle(fontSize: 12)),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_icon, _badge],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _cardInfo,
            ),
          ],
        ),
      ),
    );
  }
}

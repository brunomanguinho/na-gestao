import 'package:flutter/material.dart';
import 'package:gestao/config/app_colors.dart';
import 'package:gestao/data/sys_current.dart';
import 'package:gestao/ui/components.dart';
import 'package:gestao/utils/date_utils.dart';

TextStyle titleStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontWeight: FontWeight.w800,
);

TextStyle headerFontStyle = TextStyle(
  color: Colors.white,
  fontSize: 12,
  fontStyle: FontStyle.normal,
);

TextStyle greetingFontStyle = TextStyle(
  color: Colors.white,
  fontSize: 16,
  fontWeight: FontWeight.w800,
);

class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.greeting,
    this.infoText,
    this.showDate = true,
  });

  final String title;
  final String? greeting;
  final String? infoText;
  final bool showDate;

  String get _greeting =>
      greeting ??
      (showDate
          ? '${DateTimeUtils.getSaudacao(DateTime.now())}, ${SysCurrent.username}'
          : SysCurrent.username.toString()); // Ex.: Bom dia/Boa tarde, Fulano.

  String get _infoText =>
      infoText ?? 'Definir ou excluir informação ao usuário'; //Ex.: Algumas atividades precisam de sua atenção

  Widget? dataExtensa() {
    return showDate ? Text(DateTimeUtils.getDataExtensa(DateTime.now())) : null;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.navy,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(24, 24, 24, 68),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              FavIcon(),
              Text(title, style: titleStyle),
              NotificationButton(onPressed: () {}),
            ],
          ),
          SizedBox(height: 18),
          showDate
              ? Text(
                  DateTimeUtils.getDataExtensa(DateTime.now()),
                  style: headerFontStyle,
                )
              : SizedBox.shrink(),
          SizedBox(height: 18),
          Text(_greeting, style: greetingFontStyle),
          SizedBox(height: 18),
          Text(_infoText, style: headerFontStyle),
        ],
      ),
    );
  }
}

class UserCard extends StatelessWidget {
  const UserCard({super.key, required this.name, this.role});

  final String name;
  final String? role;

  String getInitials() {
    List<String> parts = name.split(' ');
    return '${parts[0][0]} ${parts[parts.length - 1][0]}';
  }

  String get _initials => getInitials();

  Widget get _roleWidget => role != null ? Text(role!) : SizedBox.shrink();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.all(20),
                child: EmptyAvatar(initials: _initials, width: 98, heigth: 98),
              ),
              Text(
                name,
                style: TextStyle(
                  color: AppColors.textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              _roleWidget,
            ],
          ),
        ],
      ),
    );
  }
}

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

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.all(15),
        child: Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [_icon, _badge],
            ),
            SizedBox(height: 30),
            Text(title),
            SizedBox(height: 8),
            Text("Aguardando aprovação", style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

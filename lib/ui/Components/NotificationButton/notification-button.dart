import 'package:flutter/material.dart';

class NotificationButton extends StatelessWidget {
  const NotificationButton({
    super.key,
    required this.onPressed,
    this.color = Colors.white,
  });

  final Function onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => {onPressed},
      icon: Icon(Icons.notifications_none_rounded, color: color),
      tooltip: 'Notificações',
    );
  }
}

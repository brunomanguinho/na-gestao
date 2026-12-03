import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key, required this.onPressed});

  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      label: Text("Login"),
      icon: Icon(Icons.arrow_forward),
      iconAlignment: IconAlignment.end,
    );
  }
}

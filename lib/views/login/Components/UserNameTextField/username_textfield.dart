import 'package:flutter/material.dart';

class UserNameTextField extends StatefulWidget {
  const UserNameTextField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  State<UserNameTextField> createState() => _UserNameTextFieldState();
}

class _UserNameTextFieldState extends State<UserNameTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (String? value) {
        if (value == null || value.isEmpty) {
          return 'Informe o usuário';
        }
        return null;
      },
      controller: widget.controller,
      decoration: InputDecoration(
        icon: Icon(Icons.person),
        hintText: 'Usuário...',
        hintStyle: TextStyle(
          color: Colors.grey,
          fontSize: 16,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}

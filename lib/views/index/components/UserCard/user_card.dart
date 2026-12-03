import 'package:flutter/material.dart';
import 'package:gestao/config/app_colors.dart';
import 'package:gestao/ui/Components/EmptyAvatar/empty_avatar.dart';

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

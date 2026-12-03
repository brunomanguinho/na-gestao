import 'package:flutter/material.dart';
import 'package:gestao/config/app_config.dart';
import 'package:gestao/data/sys_current.dart';
import 'package:gestao/views/index/components/ScreenHeader/screen_header.dart';
import 'package:gestao/views/index/components/UserCard/user_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ScreenHeader(
          title: AppConfig.appName,
          infoText: 'Meu perfil',
          showDate: false,
        ),
        Padding(
          padding: EdgeInsetsGeometry.all(30),
          child: UserCard(
            name: SysCurrent.username.toString(),
            role: "Analista de T.I. III",
          ),
        ),
      ],
    );
  }
}

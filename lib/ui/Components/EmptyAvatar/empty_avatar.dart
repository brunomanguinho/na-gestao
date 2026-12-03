import 'package:flutter/material.dart';
import 'package:gestao/config/app_colors.dart';

class EmptyAvatar extends StatelessWidget {
  const EmptyAvatar({
    super.key,
    required this.initials,
    required this.width,
    required this.heigth,
  });

  final String initials;
  final double width;
  final double heigth;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(148, 43, 85, 88),
        borderRadius: BorderRadius.circular(20),
      ),
      width: width,
      height: heigth,
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.bold,
            fontSize: 36,
          ),
        ),
      ),
    );
  }
}

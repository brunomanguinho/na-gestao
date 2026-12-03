import 'package:flutter/material.dart';

class LogoImage extends StatelessWidget {
  const new({
    super.key,
    required this.width,
    required this.height,
    this.white = false,
  });

  final double width;
  final double height;
  final bool white;

  @override
  Widget build(BuildContext context) {
    return Image(
      image: !white
          ? AssetImage('assets/images/logo.png')
          : AssetImage('assets/images/logo-white.png'),
      width: width,
      height: height,
    );
  }
}

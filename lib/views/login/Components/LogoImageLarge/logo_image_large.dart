import 'package:flutter/material.dart';
import 'package:gestao/ui/Components/LogoImage/logo_image.dart';

class LogoImageLarge extends StatelessWidget {
  const LogoImageLarge({super.key, this.width = 200, this.height = 200});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return LogoImage(width: width, height: width);
  }
}

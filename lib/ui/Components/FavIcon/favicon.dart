import 'package:flutter/material.dart';

class FavIcon extends StatelessWidget {
  const FavIcon({super.key, this.white = false});

  final bool white;
  final double width = 42.0;
  final double heigth = 42.0;

  @override
  Widget build(BuildContext context) {
    return Image(
      image: !white
          ? AssetImage('assets/images/favicon.png')
          : AssetImage('assets/images/favicon-white.png'),
      width: width,
      height: heigth,
    );
  }
}


import 'package:flutter/material.dart';

class ImageCustomIcon extends StatelessWidget {
  const ImageCustomIcon({
    required this.name,
    super.key,
    this.size = 24,
    this.color
  });

  final String name;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/icons/png/${name}_dark.png',
    width: size,
    height: size,
    color: color,
    filterQuality: FilterQuality.high,
  );
}

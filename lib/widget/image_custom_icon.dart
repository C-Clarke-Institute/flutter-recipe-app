
import 'package:flutter/material.dart';

class ImageCustomIcon extends StatelessWidget {
  const ImageCustomIcon({
    required this.name,
    super.key,
    this.size = 24,
    this.color,
    this.selected
  });

  final String name;
  final double size;
  final Color? color;
  final bool? selected;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/icons/png/${name}_${(selected ?? false) ? 'orange' : 'dark'}.png',
    width: size,
    height: size,
    color: color,
    filterQuality: FilterQuality.high,
  );
}

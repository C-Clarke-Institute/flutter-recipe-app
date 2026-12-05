import 'package:flutter/material.dart';

/// The asset-kit ingredient images include captions at their lower edge.
/// Keep only the illustrated portion when presenting them as small icons.
class IngredientArt extends StatelessWidget {
  const IngredientArt(this.asset, {super.key, this.size = 35});
  final String asset;
  final double size;
  @override
  Widget build(BuildContext context) => Center(
    child: ClipRect(
      child: Align(
        alignment: Alignment.topCenter,
        heightFactor: .72,
        child: Image.asset(
          asset,
          width: size,
          height: size,
          fit: BoxFit.contain,
        ),
      ),
    ),
  );
}

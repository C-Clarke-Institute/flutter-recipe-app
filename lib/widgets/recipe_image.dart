import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class RecipeImage extends StatelessWidget {
  const RecipeImage(this.url, {super.key, this.fit = BoxFit.cover});
  final String url;
  final BoxFit fit;
  @override
  Widget build(BuildContext context) => Image.network(
    url,
    width: double.infinity,
    height: double.infinity,
    fit: fit,
    loadingBuilder: (context, child, progress) => progress == null
        ? child
        : Container(
            color: const Color(0xFFF0E7DF),
            child: const Center(
              child: Icon(
                Icons.restaurant_rounded,
                size: 34,
                color: AppColors.muted,
              ),
            ),
          ),
    errorBuilder: (context, error, trace) => Container(
      color: const Color(0xFFF0E7DF),
      child: const Center(
        child: Icon(Icons.restaurant_rounded, size: 34, color: AppColors.muted),
      ),
    ),
  );
}

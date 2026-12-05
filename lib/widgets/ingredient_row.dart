import 'package:flutter/material.dart';
import '../core/app_assets.dart';
import '../core/app_theme.dart';
import 'ingredient_art.dart';

class IngredientRow extends StatelessWidget {
  const IngredientRow({
    super.key,
    required this.ingredient,
    this.checked = false,
    this.onTap,
    this.compact = false,
  });
  final String ingredient;
  final bool checked;
  final VoidCallback? onTap;
  final bool compact;
  @override
  Widget build(BuildContext context) {
    final asset = AppAssets.ingredient(ingredient);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        constraints: BoxConstraints(minHeight: compact ? 44 : 61),
        padding: EdgeInsets.symmetric(vertical: compact ? 5 : 8),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.line, width: .7)),
        ),
        child: Row(
          children: [
            Container(
              width: compact ? 31 : 43,
              height: compact ? 31 : 43,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFF2ECE6),
              ),
              child: checked
                  ? const Icon(Icons.check_rounded, color: AppColors.orange)
                  : Padding(
                      padding: const EdgeInsets.all(4),
                      child: asset == null
                          ? const Icon(
                              Icons.kitchen_outlined,
                              size: 22,
                              color: Color(0xFFAEA28E),
                            )
                          : IngredientArt(asset, size: compact ? 27 : 35),
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                ingredient,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: compact ? 13 : 14,
                  decoration: checked ? TextDecoration.lineThrough : null,
                  color: checked ? AppColors.muted : AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

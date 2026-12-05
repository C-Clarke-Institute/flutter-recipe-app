import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class RecipeLoading extends StatelessWidget {
  const RecipeLoading({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox(height: 220, child: Center(child: CircularProgressIndicator(color: AppColors.orange)));
}

class RecipeEmpty extends StatelessWidget {
  const RecipeEmpty({super.key, this.title = 'No recipes found', this.message = 'Try a different search or category.'});
  final String title, message;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(28), child: Column(children: [const Icon(Icons.restaurant_menu, size: 52, color: AppColors.orange), const SizedBox(height: 10), Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(message, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted))]));
}

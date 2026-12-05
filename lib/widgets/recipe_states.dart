import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class RecipeLoading extends StatelessWidget {
  const RecipeLoading({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 240,
    child: Center(
      child: CircularProgressIndicator(color: AppColors.orange, strokeWidth: 2),
    ),
  );
}

class RecipeEmpty extends StatelessWidget {
  const RecipeEmpty({
    super.key,
    this.title = 'No recipes found',
    this.message = 'Try a different search or category.',
    this.favorites = false,
    this.onRetry,
  });
  final String title, message;
  final bool favorites;
  final VoidCallback? onRetry;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 45, horizontal: 24),
    child: Column(
      children: [
        Image.asset(
          'assets/illustrations/empty_states/${favorites ? 'no_favorites' : 'no_recipes'}.png',
          width: 150,
          height: 150,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 24),
        Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.muted),
        ),
        if (onRetry != null)
          TextButton(onPressed: onRetry, child: const Text('Try again')),
      ],
    ),
  );
}

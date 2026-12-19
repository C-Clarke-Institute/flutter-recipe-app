
import 'package:flutter/material.dart';

class RecipeLoading extends StatelessWidget {
  const RecipeLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Center(
        child: CircularProgressIndicator(
          color: Color(0xFFFF6A00),
          strokeWidth: 2,
        ),
      ),
    );
  }
}

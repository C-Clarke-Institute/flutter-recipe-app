import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../routes/app_routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int index = 0;
  final pages = const [
    ('Discover delicious recipes', 'Find simple, healthy meals made for everyday cooking.', 'assets/branding/onboarding_food_hero.jpg'),
    ('Cook with confidence', 'Clear ingredients and step-by-step instructions make cooking feel easy.', 'assets/illustrations/onboarding/follow_steps.png'),
  ];

  void openHome() => Navigator.pushReplacementNamed(context, AppRoutes.home);

  @override
  Widget build(BuildContext context) {
    final page = pages[index];
    return Scaffold(body: SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Spacer(),
      Center(child: Image.asset(page.$3, height: 220, fit: BoxFit.cover)),
      const SizedBox(height: 32),
      Text(page.$1, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: AppColors.ink)),
      const SizedBox(height: 12),
      Text(page.$2, style: const TextStyle(fontSize: 17, height: 1.45, color: AppColors.muted)),
      const Spacer(),
      Row(children: List.generate(pages.length, (i) => Container(width: i == index ? 24 : 8, height: 8, margin: const EdgeInsets.only(right: 6), decoration: BoxDecoration(color: i == index ? AppColors.orange : const Color(0xFFD8CEC6), borderRadius: BorderRadius.circular(8))))),
      const SizedBox(height: 20),
      SizedBox(width: double.infinity, height: 56, child: FilledButton(onPressed: index == pages.length - 1 ? openHome : () => setState(() => index++), child: Text(index == pages.length - 1 ? 'Get Started' : 'Continue'))),
      if (index == 0) Center(child: TextButton(onPressed: openHome, child: const Text('Skip', style: TextStyle(color: AppColors.muted)))),
    ]))));
  }
}

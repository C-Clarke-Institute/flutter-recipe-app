import 'package:flutter/material.dart';
import '../core/app_assets.dart';
import '../core/app_theme.dart';
import '../routes/app_routes.dart';
import '../widgets/savor_components.dart';
import '../widgets/ingredient_art.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;
  static const _pages = [
    (
      'Explore Delicious',
      'Recipes',
      'Discover thousands of easy,\nhealthy and tasty recipes\nto cook at home.',
    ),
    (
      'Follow Simple',
      'Steps',
      'A little guidance goes a long way.\nCreate something delicious,\none easy step at a time.',
    ),
    (
      'Cook, Share &',
      'Enjoy',
      'Make your favorites, try something\nnew, and enjoy the joy of\na homemade meal.',
    ),
  ];
  void _home() => Navigator.pushReplacementNamed(context, AppRoutes.home);
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _pages.length,
                  onPageChanged: (index) => setState(() => _page = index),
                  itemBuilder: (context, index) => SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 34),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: constraints.maxHeight * .055),
                          SizedBox(
                            height: (constraints.maxHeight * .45).clamp(
                              190.0,
                              370.0,
                            ),
                            child: _OnboardingArt(index: index),
                          ),
                          const SizedBox(height: 16),
                          Center(child: PageDots(count: 3, current: index)),
                          const SizedBox(height: 32),
                          Text(
                            _pages[index].$1,
                            style: const TextStyle(
                              fontSize: 31,
                              height: 1.15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -.9,
                            ),
                          ),
                          Text(
                            _pages[index].$2,
                            style: const TextStyle(
                              fontSize: 31,
                              height: 1.2,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -.9,
                              color: AppColors.orange,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            _pages[index].$3,
                            style: const TextStyle(
                              fontSize: 17,
                              height: 1.45,
                              color: Color(0xFF595451),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(26, 14, 32, 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: _home,
                      child: const Text(
                        'Skip',
                        style: TextStyle(color: AppColors.muted, fontSize: 16),
                      ),
                    ),
                    RoundButton(
                      onPressed: () => _page == 2
                          ? _home()
                          : _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOut,
                            ),
                      tooltip: _page == 2
                          ? 'Start exploring'
                          : 'Next introduction',
                      orange: true,
                      size: 62,
                      child: const Icon(Icons.arrow_forward_rounded, size: 28),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

class _OnboardingArt extends StatelessWidget {
  const _OnboardingArt({required this.index});
  final int index;
  @override
  Widget build(BuildContext context) => Center(
    child: AspectRatio(
      aspectRatio: 1,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 5,
            top: 35,
            child: Transform.rotate(
              angle: -.4,
              child: Container(
                width: 110,
                height: 150,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFBA85),
                  borderRadius: BorderRadius.circular(80),
                ),
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 10,
            child: Transform.rotate(
              angle: .7,
              child: Container(
                width: 115,
                height: 170,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFC49A),
                  borderRadius: BorderRadius.circular(90),
                ),
              ),
            ),
          ),
          if (index == 0)
            Container(
              margin: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x2073532E),
                    blurRadius: 22,
                    offset: Offset(0, 12),
                  ),
                ],
              ),
              child: ClipOval(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Image.asset(AppAssets.foodHero, fit: BoxFit.cover),
                ),
              ),
            )
          else
            Image.asset(
              'assets/illustrations/onboarding/${index == 1 ? 'follow_steps' : 'cook_and_enjoy'}.png',
              width: 260,
              fit: BoxFit.contain,
            ),
          if (index == 0) ...[
            Positioned(
              top: 0,
              left: 74,
              child: Transform.rotate(
                angle: -.4,
                child: const IngredientArt(
                  'assets/ingredients/basil.png',
                  size: 43,
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 30,
              child: Transform.rotate(
                angle: .6,
                child: const IngredientArt(
                  'assets/ingredients/basil.png',
                  size: 38,
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/app_assets.dart';
import '../routes/app_routes.dart';
import '../widgets/savor_components.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.light,
    child: Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.kitchen, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x66000000),
                  Color(0x22000000),
                  Color(0x88000000),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: .49,
              widthFactor: 1,
              child: ShaderMask(
                shaderCallback: (bounds) => const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black, Colors.black],
                  stops: [0, .2, 1],
                ).createShader(bounds),
                blendMode: BlendMode.dstIn,
                child: Image.asset(AppAssets.foodHero, fit: BoxFit.cover),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(34, 0, 34, 28),
              child: Column(
                children: [
                  const Spacer(flex: 3),
                  Image.asset(
                    'assets/icons/png/chef_hat_white.png',
                    width: 86,
                    height: 76,
                  ),
                  const Text(
                    'Savor',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Georgia',
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                      fontSize: 72,
                      height: 1.2,
                      letterSpacing: -3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Discover • Cook • Enjoy',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      letterSpacing: .2,
                    ),
                  ),
                  const Spacer(flex: 6),
                  SizedBox(
                    width: double.infinity,
                    child: OrangeButton(
                      label: 'Get Started',
                      height: 58,
                      trailingAtEdge: true,
                      onPressed: () => Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.onboarding,
                      ),
                      trailing: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0xFF38302B),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

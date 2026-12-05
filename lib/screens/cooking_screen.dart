import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_assets.dart';
import '../core/app_theme.dart';
import '../providers/cooking_provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_image.dart';
import '../widgets/savor_components.dart';

class CookingScreen extends StatelessWidget {
  const CookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final session = context.watch<CookingProvider>();
    final instructions = session.recipe.instructions;
    if (instructions.isEmpty) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: Text('No cooking steps available.')),
      );
    }
    final group = session.step ~/ 3;
    final start = group * 3;
    final end = (start + 3).clamp(0, instructions.length);
    final stepImage = AppAssets.cookingStep(
      session.recipe.name,
      instructions[session.step],
    );
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back to recipe',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.chevron_left_rounded, size: 29),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 4, 24, 12),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Cooking Steps',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(fontSize: 21),
                        ),
                      ),
                      Text(
                        '${session.step + 1} / ${instructions.length}',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: AppColors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(21),
                    child: AspectRatio(
                      aspectRatio: 1.6,
                      child: stepImage != null
                          ? Image.asset(stepImage, fit: BoxFit.cover)
                          : RecipeImage(session.recipe.image),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(end - start, (index) {
                    final number = start + index;
                    final active = session.step == number;
                    return InkWell(
                      onTap: () => session.selectStep(number),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        decoration: const BoxDecoration(
                          border: Border(
                            bottom: BorderSide(color: AppColors.line),
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: active ? AppColors.gradient : null,
                                color: active ? null : const Color(0xFFECE4DE),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                '${number + 1}',
                                style: TextStyle(
                                  color: active ? Colors.white : AppColors.ink,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 13),
                            Expanded(
                              child: Text(
                                instructions[number],
                                style: const TextStyle(
                                  fontSize: 14,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 22),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RoundButton(
                    onPressed: session.step == 0
                        ? () => Navigator.pop(context)
                        : session.previous,
                    tooltip: 'Previous step',
                    child: const Icon(Icons.arrow_back_rounded, size: 22),
                  ),
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: FittedBox(
                        child: PageDots(
                          count: (instructions.length / 3).ceil(),
                          current: group,
                        ),
                      ),
                    ),
                  ),
                  OrangeButton(
                    height: 46,
                    label: session.isLastStep ? 'Finish' : 'Next',
                    trailing: Icon(
                      session.isLastStep
                          ? Icons.check_rounded
                          : Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: () async {
                      if (!session.isLastStep) {
                        session.next();
                        return;
                      }
                      context.read<RecipeProvider>().markCooked(session.recipe);
                      await showDialog<void>(
                        context: context,
                        builder: (context) => AlertDialog(
                          icon: const SavorIcon(
                            'chef_hat',
                            active: true,
                            size: 44,
                          ),
                          title: const Text('Made with love!'),
                          content: const Text(
                            'Your meal is ready. Enjoy every bite.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Enjoy'),
                            ),
                          ],
                        ),
                      );
                      if (context.mounted) Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

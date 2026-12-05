import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/savor_components.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFD5AC), AppColors.cream, AppColors.cream],
        stops: [0, .52, 1],
      ),
    ),
    child: SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 48, 18, 30),
        children: [
          Center(
            child: Stack(
              children: [
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFFF0E0),
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 53,
                    color: Color(0xFF916C47),
                  ),
                ),
                Positioned(
                  bottom: 1,
                  right: 0,
                  child: Container(
                    width: 27,
                    height: 27,
                    decoration: BoxDecoration(
                      gradient: AppColors.gradient,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const Center(
            child: Text(
              'Prashan Silva',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 5),
          const Center(
            child: Text(
              'Food Lover & Home Cook',
              style: TextStyle(fontSize: 14, color: Color(0xFF645C55)),
            ),
          ),
          const SizedBox(height: 34),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: .92),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                _ProfileRow(
                  'My Recipes',
                  'chef_hat',
                  () => Navigator.pushNamed(context, AppRoutes.myRecipes),
                ),
                const Divider(indent: 45),
                _ProfileRow(
                  'Favorite Recipes',
                  'heart',
                  () => context.read<RecipeProvider>().selectTab(2),
                ),
                const Divider(indent: 45),
                _ProfileRow(
                  'Cooking History',
                  'clock',
                  () => Navigator.pushNamed(context, AppRoutes.history),
                ),
                const Divider(indent: 45),
                _ProfileRow(
                  'Settings',
                  'settings',
                  () => Navigator.pushNamed(context, AppRoutes.settings),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow(this.label, this.icon, this.onTap);
  final String label, icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 21),
      child: Row(
        children: [
          SavorIcon(
            icon,
            active: icon == 'heart' || icon == 'chef_hat',
            size: 24,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 24,
          ),
        ],
      ),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import '../widgets/savor_components.dart';
import 'explore_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    return Scaffold(
      body: IndexedStack(
        index: provider.selectedTab,
        children: const [
          HomeScreen(),
          ExploreScreen(),
          FavoritesScreen(),
          ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        color: const Color(0xFFFFFCFA),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 72,
            child: Row(
              children: List.generate(4, (index) {
                const labels = ['Home', 'Explore', 'Favorites', 'Profile'];
                const icons = ['home', 'search', 'heart', 'profile'];
                const selectedIcons = [
                  Icons.home_rounded,
                  Icons.explore_rounded,
                  Icons.favorite_rounded,
                  Icons.person_rounded,
                ];
                final selected = index == provider.selectedTab;
                return Expanded(
                  child: Semantics(
                    selected: selected,
                    button: true,
                    label: '${labels[index]} tab',
                    child: InkWell(
                      onTap: () => provider.selectTab(index),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (selected)
                            Icon(
                              selectedIcons[index],
                              color: AppColors.orange,
                              size: 26,
                            )
                          else
                            SavorIcon(icons[index], size: 25),
                          const SizedBox(height: 5),
                          Text(
                            labels[index],
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: selected
                                  ? AppColors.orange
                                  : AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

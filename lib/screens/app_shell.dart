
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recipe/providers/app_state_provider.dart';
import 'package:recipe/screens/dashboard_screen.dart';
import 'package:recipe/screens/explore_screen.dart';
import 'package:recipe/screens/favourite_screen.dart';
import 'package:recipe/screens/profile_screen.dart';

import '../routes/app_route.dart';
import '../widget/image_custom_icon.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<AppStateProvider>();

    return Scaffold(
        body: IndexedStack(
          index: provider.selectedTab,
          children: [
            DashboardScreen(),
            ExploreScreen(),
            FavouriteScreen(),
            ProfileScreen()
          ],
        ),
        bottomNavigationBar: Container(
          color: Color(0xFFFFFCFA),
          child: SafeArea(
              top: false,
              child: SizedBox(
                height: 72,
                child: Row(
                  children: [
                    Expanded(
                        child: Semantics(
                          selected: provider.selectedTab == 0,
                          button: true,
                          label: 'Home',
                          child: InkWell(
                            onTap: () => provider.selectTab(0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageCustomIcon(name: 'Home', size: 25, selected: provider.selectedTab == 0),
                                const SizedBox( height: 5,),
                                Text(
                                  'Home',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                      color: provider.selectedTab == 0 ? Color(0xFFFF6A00) : Colors.black
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                    ),
                    Expanded(
                        child: Semantics(
                          selected: provider.selectedTab == 1,
                          button: true,
                          label: 'Explore',
                          child: InkWell(
                            onTap: () => provider.selectTab(1),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageCustomIcon(name: 'search', size: 25, selected: provider.selectedTab == 1),
                                const SizedBox( height: 5,),
                                Text(
                                  'Explore',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                      color: provider.selectedTab == 1 ? Color(0xFFFF6A00) : Colors.black
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                    ),
                    Expanded(
                        child: Semantics(
                          selected: provider.selectedTab == 2,
                          button: true,
                          label: 'Favourites',
                          child: InkWell(
                            onTap: () => provider.selectTab(2),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageCustomIcon(name: 'heart', size: 25,selected: provider.selectedTab == 2),
                                const SizedBox( height: 5,),
                                Text(
                                  'Favourites',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                      color: provider.selectedTab == 2 ? Color(0xFFFF6A00) : Colors.black
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                    ),
                    Expanded(
                        child: Semantics(
                          selected: provider.selectedTab == 3,
                          button: true,
                          label: 'Profile',
                          child: InkWell(
                            onTap: () => provider.selectTab(3),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ImageCustomIcon(name: 'profile', size: 25, selected: provider.selectedTab == 3,),
                                const SizedBox( height: 5,),
                                Text(
                                  'Profile',
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                      color: provider.selectedTab == 3 ? Color(0xFFFF6A00) : Colors.black
                                  ),
                                )
                              ],
                            ),
                          ),
                        )
                    )
                  ],
                ),
              )
          ),
        )
    );
  }
}

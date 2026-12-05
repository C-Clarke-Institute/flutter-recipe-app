import 'package:flutter/material.dart';

import '../core/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
        Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(color: const Color(0xFFFFD8B5), borderRadius: BorderRadius.circular(24)), child: const Column(children: [CircleAvatar(radius: 40, backgroundColor: Colors.white, child: Icon(Icons.person, size: 42, color: AppColors.orange)), SizedBox(height: 12), Text('Prashan Silva', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800)), Text('Food Lover & Home Cook', style: TextStyle(color: AppColors.muted))])),
        const SizedBox(height: 22), ...['My Recipes', 'Favorite Recipes', 'Cooking History', 'Settings'].map((item) => ListTile(contentPadding: EdgeInsets.zero, leading: Icon(item == 'Settings' ? Icons.settings_outlined : Icons.favorite_border, color: AppColors.orange), title: Text(item, style: const TextStyle(fontWeight: FontWeight.w600)), trailing: const Icon(Icons.chevron_right))),
      ]));
}

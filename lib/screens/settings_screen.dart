import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../routes/app_routes.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Settings')),
    body: ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              ListTile(
                title: const Text('Replay introduction'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.pushNamed(context, AppRoutes.onboarding),
              ),
              const Divider(),
              ListTile(
                title: const Text('About Savor'),
                subtitle: const Text('Discover • Cook • Enjoy'),
                onTap: () => showAboutDialog(
                  context: context,
                  applicationName: 'Savor',
                  applicationVersion: '1.0.0',
                  children: [
                    const Text(
                      'Everyday inspiration for your home kitchen. Recipe content provided by DummyJSON.',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

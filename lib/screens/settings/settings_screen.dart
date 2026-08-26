import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../widgets/settings_tile.dart';

/// Static settings screen — toggles are local UI state only
/// (no persistence/backend in v1).
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailOffers = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SettingsTile(
              icon: Icons.notifications_outlined,
              title: 'Push Notifications',
              subtitle: 'Order updates and offers',
              trailing: Switch(
                value: _pushNotifications,
                activeColor: AppColors.primary,
                onChanged: (value) =>
                    setState(() => _pushNotifications = value),
              ),
            ),
            const Divider(height: 24),
            SettingsTile(
              icon: Icons.mail_outline_rounded,
              title: 'Email Offers',
              subtitle: 'Promotions and discounts',
              trailing: Switch(
                value: _emailOffers,
                activeColor: AppColors.primary,
                onChanged: (value) => setState(() => _emailOffers = value),
              ),
            ),
            const Divider(height: 24),
            SettingsTile(
              icon: Icons.language_rounded,
              title: 'Language',
              subtitle: 'English',
              onTap: () {},
            ),
            const Divider(height: 24),
            SettingsTile(
              icon: Icons.info_outline_rounded,
              title: 'About FoodieGo',
              subtitle: 'Version 1.0.0',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
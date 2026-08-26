import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/mock_user.dart';
import '../../services/favorites_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/responsive_utils.dart';
import '../../widgets/settings_tile.dart';
import '../favorites/favorites_screen.dart';
import '../orders/orders_screen.dart';
import '../settings/settings_screen.dart';

/// Profile hub: user info, and links to Favorites, Orders, and Settings.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesCount = context.watch<FavoritesProvider>().favorites.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: ResponsiveUtils.maxContentWidth(context),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildUserHeader(),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 8),
                SettingsTile(
                  icon: Icons.favorite_border_rounded,
                  title: 'Favorites',
                  subtitle: '$favoritesCount saved item${favoritesCount == 1 ? '' : 's'}',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                    );
                  },
                ),
                const Divider(height: 24),
                SettingsTile(
                  icon: Icons.receipt_long_outlined,
                  title: 'My Orders',
                  subtitle: 'View past orders',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const OrdersScreen()),
                    );
                  },
                ),
                const Divider(height: 24),
                SettingsTile(
                  icon: Icons.settings_outlined,
                  title: 'Settings',
                  subtitle: 'Notifications, language, and more',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    );
                  },
                ),
                const Divider(height: 24),
                SettingsTile(
                  icon: Icons.logout_rounded,
                  title: 'Log Out',
                  iconColor: AppColors.error,
                  onTap: () {
                    // No auth in v1 — this is a static placeholder action.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Log out is not available in this demo'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserHeader() {
    return Row(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundColor: AppColors.surfaceMuted,
          backgroundImage: NetworkImage(mockUser.avatarUrl),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                mockUser.name,
                style: AppTextStyles.heading2,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                mockUser.email,
                style: AppTextStyles.bodyMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
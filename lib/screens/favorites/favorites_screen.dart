import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/favorites_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/responsive_utils.dart';
import '../../widgets/food_card.dart';
import '../food_details/food_details_screen.dart';

/// Displays all foods the user has favorited. Rebuilds automatically
/// whenever FavoritesProvider changes (via Consumer/context.watch).
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final favorites = favoritesProvider.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: SafeArea(
        child: favorites.isEmpty
            ? _buildEmptyState()
            : _buildFavoritesGrid(context, favoritesProvider, favorites),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.favorite_border_rounded,
                size: 56, color: AppColors.textHint),
            SizedBox(height: 16),
            Text(
              'No favorites yet',
              style: AppTextStyles.sectionTitle,
            ),
            SizedBox(height: 8),
            Text(
              'Tap the heart icon on any dish to save it here.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoritesGrid(BuildContext context,
      FavoritesProvider favoritesProvider,
      List favorites,) {
    final padding = ResponsiveUtils.contentPadding(context);
    return Center(
      child: SizedBox(
        width: ResponsiveUtils.maxContentWidth(context),
        child: GridView.builder(
          padding: EdgeInsets.all(padding),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: ResponsiveUtils.gridColumns(context),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final food = favorites[index];
            return FoodCard(
              food: food,
              isFavorite: true,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => FoodDetailsScreen(food: food),
                  ),
                );
              },
              onFavoriteTap: () => favoritesProvider.toggleFavorite(food),
            );
          },
        ),
      ),
    );
  }
}
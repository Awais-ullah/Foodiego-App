import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/category.dart';
import '../../services/food_repository.dart';
import '../../services/favorites_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/responsive_utils.dart';
import '../../widgets/food_card.dart';
import '../food_details/food_details_screen.dart';

/// Shows all dishes belonging to one category (e.g. all Pizza items)
/// as a picture grid — opened when a category chip is tapped.
class CategoryFoodsScreen extends StatelessWidget {
  final FoodCategory category;

  const CategoryFoodsScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final foods = FoodRepository().getFoodsByCategory(category.id);
    final favoritesProvider = context.watch<FavoritesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(category.icon, color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text(category.name),
          ],
        ),
      ),
      body: SafeArea(
        child: foods.isEmpty
            ? _buildEmptyState()
            : Center(
          child: SizedBox(
            width: ResponsiveUtils.maxContentWidth(context),
            child: GridView.builder(
              padding: EdgeInsets.all(ResponsiveUtils.contentPadding(context)),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: ResponsiveUtils.gridColumns(context),
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 0.72,
              ),
              itemCount: foods.length,
              itemBuilder: (context, index) {
                final food = foods[index];
                return FoodCard(
                  food: food,
                  isFavorite: favoritesProvider.isFavorite(food.id),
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
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(category.icon, size: 56, color: AppColors.textHint),
            const SizedBox(height: 16),
            Text('No ${category.name} dishes yet',
                style: AppTextStyles.sectionTitle),
          ],
        ),
      ),
    );
  }
}
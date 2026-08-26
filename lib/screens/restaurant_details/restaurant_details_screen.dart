import 'package:flutter/material.dart';
import '../../models/category.dart';
import '../../models/food_item.dart';
import '../../models/restaurant.dart';
import '../../services/food_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/food_list_item.dart';
import '../../widgets/rating_badge.dart';
import '../food_details/food_details_screen.dart';

/// Shows a single restaurant's cover, info, and its menu — filterable
/// by category, with each item tappable toward Food Details.
class RestaurantDetailsScreen extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailsScreen({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDetailsScreen> createState() =>
      _RestaurantDetailsScreenState();
}

class _RestaurantDetailsScreenState extends State<RestaurantDetailsScreen> {
  final FoodRepository _repository = FoodRepository();

  late final List<FoodItem> _menu;
  late final List<FoodCategory> _menuCategories;
  String _selectedCategoryId = 'all';

  @override
  void initState() {
    super.initState();
    _menu = _repository.getFoodsByRestaurant(widget.restaurant.id);
    _menuCategories = _buildMenuCategories();
  }

  /// Builds the "All" chip plus only the categories that actually
  /// appear in this restaurant's menu (no point showing empty filters).
  List<FoodCategory> _buildMenuCategories() {
    final allCategories = _repository.getCategories();
    final presentIds = _menu.map((f) => f.categoryId).toSet();
    final relevant =
    allCategories.where((c) => presentIds.contains(c.id)).toList();
    final allChip = allCategories.firstWhere((c) => c.id == 'all');
    return [allChip, ...relevant];
  }

  List<FoodItem> get _filteredMenu {
    if (_selectedCategoryId == 'all') return _menu;
    return _menu.where((f) => f.categoryId == _selectedCategoryId).toList();
  }

  @override
  Widget build(BuildContext context) {
    final restaurant = widget.restaurant;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            backgroundColor: AppColors.surface,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    restaurant.coverImageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: AppColors.surfaceMuted,
                      child: const Icon(Icons.image_not_supported_outlined,
                          color: AppColors.textHint, size: 40),
                    ),
                  ),
                  // Gradient scrim so the back button stays visible
                  // regardless of the image's colors.
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.35),
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.45),
                        ],
                        stops: const [0.0, 0.5, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: _buildInfoSection(restaurant),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Text('Menu', style: AppTextStyles.sectionTitle),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _menuCategories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final category = _menuCategories[index];
                  return CategoryChipWidget(
                    category: category,
                    isSelected: category.id == _selectedCategoryId,
                    onTap: () =>
                        setState(() => _selectedCategoryId = category.id),
                  );
                },
              ),
            ),
          ),
          _buildMenuListSliver(),
        ],
      ),
    );
  }

  Widget _buildInfoSection(Restaurant restaurant) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(restaurant.name, style: AppTextStyles.heading2),
        const SizedBox(height: 6),
        Text(restaurant.cuisineTag, style: AppTextStyles.bodyMedium),
        const SizedBox(height: 12),
        Row(
          children: [
            RatingBadge(rating: restaurant.rating),
            const SizedBox(width: 10),
            const Icon(Icons.location_on_outlined,
                size: 16, color: AppColors.textHint),
            const SizedBox(width: 2),
            Expanded(
              child: Text(
                restaurant.location,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption,
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.timer_outlined,
                size: 16, color: AppColors.textHint),
            const SizedBox(width: 2),
            Text('${restaurant.deliveryTimeMinutes} min',
                style: AppTextStyles.caption),
          ],
        ),
      ],
    );
  }

  Widget _buildMenuListSliver() {
    final items = _filteredMenu;

    if (items.isEmpty) {
      return SliverPadding(
        padding: const EdgeInsets.all(32),
        sliver: SliverToBoxAdapter(
          child: Center(
            child: Column(
              children: const [
                Icon(Icons.restaurant_menu_rounded,
                    size: 40, color: AppColors.textHint),
                SizedBox(height: 12),
                Text('No items in this category yet',
                    style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final food = items[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FoodListItem(
                food: food,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => FoodDetailsScreen(food: food),
                    ),
                  );
                },
              ),
            );
          },
          childCount: items.length,
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/category.dart';
import '../../models/food_item.dart';
import '../../models/restaurant.dart';
import '../../services/favorites_provider.dart';
import '../../services/food_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/responsive_utils.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/food_card.dart';
import '../../widgets/restaurant_card.dart';
import '../../widgets/search_bar_widget.dart';
import '../../widgets/section_title.dart';
import '../category_foods/category_foods_screen.dart';
import '../restaurant_details/restaurant_details_screen.dart';
import '../food_details/food_details_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/favorites_provider.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FoodRepository _repository = FoodRepository();
  final TextEditingController _searchController = TextEditingController();

  late final List<FoodCategory> _categories;
  late final List<Restaurant> _restaurants;
  late final List<FoodItem> _popularFoods;
  late final List<FoodItem> _recommendedFoods;

  String _selectedCategoryId = 'all';
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _categories = _repository.getCategories();
    _restaurants = _repository.getRestaurants();
    _popularFoods = _repository.getPopularFoods();
    _recommendedFoods = _repository.getRecommendedFoods();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Applies both the selected category filter and the search query
  /// on top of the full food list. Pure function of current state —
  /// no side effects, easy to reason about.
  List<FoodItem> get _filteredFoods {
    final byCategory = _repository.getFoodsByCategory(_selectedCategoryId);
    if (_searchQuery.trim().isEmpty) return byCategory;
    final query = _searchQuery.trim().toLowerCase();
    return byCategory
        .where((f) => f.name.toLowerCase().contains(query))
        .toList();
  }

  bool get _isSearching => _searchQuery.trim().isNotEmpty;

  @override
  @override
  Widget build(BuildContext context) {
     final favoritesProvider = context.watch<FavoritesProvider>();
    final horizontalPadding = ResponsiveUtils.contentPadding(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: ResponsiveUtils.maxContentWidth(context),
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(horizontalPadding, 16, horizontalPadding, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildGreeting(),
                        const SizedBox(height: 20),
                        SearchBarWidget(
                          controller: _searchController,
                          onChanged: (value) {
                            setState(() => _searchQuery = value);
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                if (_isSearching)
                  _buildSearchResultsSliver(favoritesProvider)
                else ...[
                  SliverToBoxAdapter(child: _buildCategoriesSection(horizontalPadding)),
                  SliverToBoxAdapter(child: _buildRestaurantsSection(horizontalPadding)),
                  SliverToBoxAdapter(child: _buildPopularFoodsSection(favoritesProvider, horizontalPadding)),
                  SliverToBoxAdapter(child: _buildRecommendedSection(favoritesProvider, horizontalPadding)),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Hello there 👋', style: AppTextStyles.bodyMedium),
        const SizedBox(height: 4),
        Text('What would you like to eat today?',
            style: AppTextStyles.heading2),
      ],
    );
  }

  Widget _buildCategoriesSection(double horizontalPadding) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = _categories[index];
          return CategoryChipWidget(
            category: category,
            isSelected: category.id == _selectedCategoryId,
            onTap: () {
              if (category.id == 'all') {
                setState(() => _selectedCategoryId = category.id);
              } else {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CategoryFoodsScreen(category: category),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildRestaurantsSection(double horizontalPadding) {
    if (_restaurants.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: const SectionTitle(title: 'Popular restaurants'),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 190,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _restaurants.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final restaurant = _restaurants[index];
                return SingleChildScrollView(
                  child: RestaurantCard(
                    restaurant: restaurant,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => RestaurantDetailsScreen(restaurant: restaurant),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularFoodsSection(FavoritesProvider favoritesProvider,double horizontalPadding ) {
    if (_popularFoods.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: const SectionTitle(title: 'Popular dishes'),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 210,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _popularFoods.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final food = _popularFoods[index];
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
        ],
      ),
    );
  }

  Widget _buildRecommendedSection(FavoritesProvider favoritesProvider,double horizontalPadding) {
    if (_recommendedFoods.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: const SectionTitle(title: 'Recommended for you'),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 210,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _recommendedFoods.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final food = _recommendedFoods[index];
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
        ],
      ),
    );
  }

  /// Search results shown as a responsive grid when the user is typing.
  Widget _buildSearchResultsSliver(FavoritesProvider favoritesProvider) {
    final results = _filteredFoods;

    if (results.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.search_off_rounded,
                    size: 48, color: AppColors.textHint),
                const SizedBox(height: 12),
                Text('No results for "$_searchQuery"',
                    style: AppTextStyles.bodyMedium,
                    textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        ResponsiveUtils.contentPadding(context),
        8,
        ResponsiveUtils.contentPadding(context),
        24,
      ),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: ResponsiveUtils.gridColumns(context),
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 0.72,
        ),
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            final food = results[index];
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
          childCount: results.length,
        ),
      ),
    );
  }
}
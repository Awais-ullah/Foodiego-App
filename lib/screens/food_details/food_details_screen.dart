import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/food_item.dart';
import '../../services/cart_provider.dart';
import '../../services/favorites_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../widgets/quantity_selector.dart';
import '../../widgets/rating_badge.dart';


/// Shows full details of a single food item, lets the user pick a
/// quantity, and add it to the cart. Price updates live as quantity
/// changes (calculated in a getter, not duplicated in the UI).
class FoodDetailsScreen extends StatefulWidget {
  final FoodItem food;

  const FoodDetailsScreen({
    super.key,
    required this.food,
  });

  @override
  State<FoodDetailsScreen> createState() => _FoodDetailsScreenState();
}

class _FoodDetailsScreenState extends State<FoodDetailsScreen> {
  int _quantity = 1;

  double get _totalPrice => widget.food.price * _quantity;

  void _handleAddToCart() {
    context.read<CartProvider>().addItem(widget.food, quantity: _quantity);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Added $_quantity × ${widget.food.name} '
              '(\$${_totalPrice.toStringAsFixed(2)}) to cart',
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.textPrimary,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final food = widget.food;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildImageHeader(context, food),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: _buildDetails(food),
                    ),
                  ],
                ),
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageHeader(BuildContext context, FoodItem food) {
    final favoritesProvider = context.watch<FavoritesProvider>();
    final isFavorite = favoritesProvider.isFavorite(food.id);

    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 1.2,
          child: Image.network(
            food.imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.surfaceMuted,
              child: const Icon(Icons.image_not_supported_outlined,
                  color: AppColors.textHint, size: 40),
            ),
          ),
        ),
        Positioned(
          top: 12,
          left: 12,
          child: _CircleIconButton(
            icon: Icons.arrow_back_rounded,
            onTap: () => Navigator.of(context).pop(),
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: _CircleIconButton(
            icon: isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            iconColor: isFavorite ? AppColors.primary : AppColors.textPrimary,
            onTap: () => favoritesProvider.toggleFavorite(food),
          ),
        ),
      ],
    );
  }

  Widget _buildDetails(FoodItem food) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(food.name, style: AppTextStyles.heading2),
            ),
            const SizedBox(width: 12),
            RatingBadge(rating: food.rating),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          food.description,
          style: AppTextStyles.bodyMedium.copyWith(height: 1.5),
        ),
        const SizedBox(height: 20),
        const Divider(),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Quantity', style: AppTextStyles.sectionTitle),
            QuantitySelector(
              quantity: _quantity,
              onChanged: (value) => setState(() => _quantity = value),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Total price', style: AppTextStyles.caption),
                  const SizedBox(height: 2),
                  Text(
                    '\$${_totalPrice.toStringAsFixed(2)}',
                    style: AppTextStyles.priceLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: _handleAddToCart,
                icon: const Icon(Icons.shopping_bag_outlined, size: 20),
                label: const Text('Add to Cart'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: iconColor ?? AppColors.textPrimary),
      ),
    );
  }
}
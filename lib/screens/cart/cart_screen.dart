import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/cart_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';
import '../../theme/responsive_utils.dart';
import '../../widgets/cart_item_tile.dart';
import '../checkout/checkout_confirmation_screen.dart';


/// Shows all items in the cart with quantity controls, removal,
/// and a full price breakdown (subtotal, delivery fee, total).
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: SafeArea(
        child: Center(
          child: SizedBox(
              width: ResponsiveUtils.maxContentWidth(context),
              child: cart.isEmpty ? _buildEmptyState() : _buildCartContent(context, cart)),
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
          children: const [
            Icon(Icons.shopping_bag_outlined,
                size: 56, color: AppColors.textHint),
            SizedBox(height: 16),
            Text('Your cart is empty', style: AppTextStyles.sectionTitle),
            SizedBox(height: 8),
            Text(
              'Add some delicious food to get started.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCartContent(BuildContext context, CartProvider cart) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: cart.items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final cartItem = cart.items[index];
              return CartItemTile(
                cartItem: cartItem,
                onQuantityChanged: (newQuantity) {
                  if (newQuantity > cartItem.quantity) {
                    cart.increaseQuantity(cartItem.food.id);
                  } else {
                    cart.decreaseQuantity(cartItem.food.id);
                  }
                },
                onRemove: () => cart.removeItem(cartItem.food.id),
              );
            },
          ),
        ),
        _buildPriceSummaryBar(context, cart),
      ],
    );
  }

  Widget _buildPriceSummaryBar(BuildContext context, CartProvider cart) {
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildPriceRow('Subtotal', cart.subtotal),
            const SizedBox(height: 8),
            _buildPriceRow('Delivery fee', cart.currentDeliveryFee),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(height: 1),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Total', style: AppTextStyles.sectionTitle),
                Text(
                  '\$${cart.total.toStringAsFixed(2)}',
                  style: AppTextStyles.priceLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _handleCheckout(context, cart),
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyMedium),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _handleCheckout(BuildContext context, CartProvider cart) {
    final orderTotal = cart.total;
    final orderItemCount = cart.totalItemCount;

    // Capture the values before clearing, then clear the cart to
    // simulate a completed order (no real payment, per v1 scope).
    cart.clearCart();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CheckoutConfirmationScreen(
          orderTotal: orderTotal,
          itemCount: orderItemCount,
        ),
      ),
    );
  }
}
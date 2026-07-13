import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../data/models/models.dart';
import '../../../shared_widgets/buttons.dart';
import '../../../shared_widgets/empty_states.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  final _couponController = TextEditingController();
  bool _showCouponField = false;

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cart = ref.watch(cartProvider);
    final cartTotal = ref.watch(cartTotalProvider);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('My Cart (${cart.itemCount})'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: cart.items.isEmpty
          ? EmptyStateView.cart(onBrowse: () => context.go('/collections'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return _CartItemCard(
                            item: item,
                            onRemove: () {
                              ref
                                  .read(cartProvider.notifier)
                                  .removeFromCart(item.id);
                              HapticFeedback.lightImpact();
                            },
                            onQuantityChange: (qty) {
                              ref
                                  .read(cartProvider.notifier)
                                  .updateQuantity(item.id, qty);
                            },
                          )
                          .animate()
                          .fadeIn(delay: (index * 50).ms)
                          .slideX(begin: 0.1, end: 0);
                    },
                  ),
                ),

                // Coupon section
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                  ),
                  child: _showCouponField
                      ? Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: _couponController,
                                decoration: InputDecoration(
                                  hintText: 'Enter coupon code',
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      Icons.check,
                                      color: colorScheme.primary,
                                    ),
                                    onPressed: () {
                                      ref
                                          .read(cartProvider.notifier)
                                          .applyCoupon(_couponController.text);
                                      setState(() => _showCouponField = false);
                                    },
                                  ),
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close),
                              onPressed: () =>
                                  setState(() => _showCouponField = false),
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            Icon(
                              Icons.local_offer_outlined,
                              color: colorScheme.primary,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Expanded(
                              child: Text(
                                cart.appliedCoupon != null
                                    ? 'Coupon applied: ${cart.appliedCoupon}'
                                    : 'Have a coupon?',
                                style: textTheme.bodyMedium,
                              ),
                            ),
                            TextButton(
                              onPressed: () =>
                                  setState(() => _showCouponField = true),
                              child: Text(
                                cart.appliedCoupon != null ? 'Change' : 'Apply',
                              ),
                            ),
                          ],
                        ),
                ),

                // Order summary
                Container(
                  margin: const EdgeInsets.all(AppSpacing.screenHorizontal),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Column(
                    children: [
                      _SummaryRow(label: 'Subtotal', value: cartTotal.subtotal),
                      if (cartTotal.discount > 0)
                        _SummaryRow(
                          label: 'Discount',
                          value: -cartTotal.discount,
                          isDiscount: true,
                        ),
                      _SummaryRow(
                        label: 'Making Charges',
                        value: cartTotal.makingCharges,
                      ),
                      _SummaryRow(label: 'GST (3%)', value: cartTotal.gst),
                      _SummaryRow(
                        label: 'Delivery',
                        value: cartTotal.deliveryCharge > 0
                            ? cartTotal.deliveryCharge
                            : 0,
                        isFree: cartTotal.deliveryCharge == 0,
                      ),
                      Divider(
                        height: AppSpacing.lg,
                        color: colorScheme.outlineVariant,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Grand Total',
                            style: textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '₹${cartTotal.grandTotal.toStringAsFixed(0)}',
                            style: textTheme.titleLarge?.copyWith(
                              color: colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: PrimaryButton(
                  text: 'Proceed to Checkout',
                  onPressed: () => context.push('/checkout'),
                ),
              ),
            ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onRemove;
  final ValueChanged<int> onQuantityChange;

  const _CartItemCard({
    required this.item,
    required this.onRemove,
    required this.onQuantityChange,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.md),
            child: CachedNetworkImage(
              imageUrl: item.productImage,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => Container(
                width: 80,
                height: 80,
                color: colorScheme.surfaceContainerHighest,
                child: Icon(
                  Icons.diamond_outlined,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.productName,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, size: 20),
                      color: colorScheme.onSurfaceVariant,
                      onPressed: onRemove,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.tier,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                if (item.size != null) ...[
                  const SizedBox(height: 2),
                  Text('Size: ${item.size}', style: textTheme.bodySmall),
                ],
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Quantity
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: colorScheme.outlineVariant),
                        borderRadius: BorderRadius.circular(AppSpacing.sm),
                      ),
                      child: Row(
                        children: [
                          _QuantityButton(
                            icon: Icons.remove,
                            onTap: () => onQuantityChange(item.quantity - 1),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.md,
                            ),
                            child: Text(
                              item.quantity.toString(),
                              style: textTheme.bodyMedium,
                            ),
                          ),
                          _QuantityButton(
                            icon: Icons.add,
                            onTap: () => onQuantityChange(item.quantity + 1),
                          ),
                        ],
                      ),
                    ),
                    // Price
                    Text(
                      '₹${item.totalPrice.toStringAsFixed(0)}',
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        child: Icon(icon, size: 16, color: colorScheme.onSurface),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final double value;
  final bool isDiscount;
  final bool isFree;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isDiscount = false,
    this.isFree = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            isFree
                ? 'FREE'
                : isDiscount
                ? '-₹${value.toStringAsFixed(0)}'
                : '₹${value.toStringAsFixed(0)}',
            style: textTheme.bodyMedium?.copyWith(
              color: isDiscount || isFree
                  ? Colors.green
                  : colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/providers/providers.dart';
import '../../../core/providers/wishlist_provider.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/utils/price_calculator.dart';
import '../../../data/models/models.dart';
import '../../../shared_widgets/buttons.dart';
import '../../../shared_widgets/badges.dart';
import '../../../shared_widgets/detail_widgets.dart';
import '../../../shared_widgets/snackbar.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  String? _selectedSize;
  int _currentImageIndex = 0;
  bool _showFullDescription = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final product = ref.watch(productByIdProvider(widget.productId));
    final rates = ref.watch(liveRatesProvider);
    final isWishlisted = ref.watch(isInWishlistProvider(widget.productId));
    final goldColor = colorScheme.primary;

    if (product == null) {
      return Scaffold(
        backgroundColor: colorScheme.surface,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final priceCalc = PriceCalculator.calculatePrice(
      weightGrams: product.weightGrams,
      metalType: product.metalType,
      purity: product.purity,
      makingChargeType: product.makingChargeType,
      makingChargeValue: product.makingChargeValue,
      stoneCharges: product.stoneCharges,
      ratePerGram: rates.gold22kPerGram,
    );

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          // Image gallery
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            backgroundColor: colorScheme.surfaceContainerHighest,
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.arrow_back_ios_new, size: 18, color: colorScheme.onSurface),
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  ref.read(wishlistProvider.notifier).toggleWishlist(product);
                  HapticFeedback.lightImpact();
                },
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isWishlisted ? Icons.favorite : Icons.favorite_border,
                    size: 20,
                    color: isWishlisted ? colorScheme.error : colorScheme.onSurface,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.share_outlined, size: 18, color: colorScheme.onSurface),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                    PageView.builder(
                    onPageChanged: (index) => setState(() => _currentImageIndex = index),
                    itemCount: product.images.length,
                    itemBuilder: (context, index) {
                      return Hero(
                        tag: 'product_${product.id}_$index',
                        child: CachedNetworkImage(
                          imageUrl: product.images[index],
                          fit: BoxFit.cover,
                          placeholder: (_, _) => Container(
                            color: colorScheme.surfaceContainerHighest,
                          ),
                          errorWidget: (_, _, _) => Container(
                            color: colorScheme.surfaceContainerHighest,
                            child: Icon(Icons.diamond_outlined, size: 80, color: colorScheme.onSurfaceVariant),
                          ),
                        ),
                      );
                    },
                  ),
                  // Page indicator
                  if (product.images.length > 1)
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(product.images.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentImageIndex == index ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: _currentImageIndex == index
                                  ? goldColor
                                  : colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                            ),
                          );
                        }),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tier badge
                  TierBadge(tier: product.tier.displayName),

                  const SizedBox(height: AppSpacing.md),

                  // Name
                  Text(
                    product.name,
                    style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ).animate().fadeIn().slideX(begin: 0.1, end: 0),

                  const SizedBox(height: AppSpacing.sm),

                  // Rating
                  Row(
                    children: [
                      RatingStars(
                        rating: product.rating,
                        reviewCount: product.reviewCount,
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: product.isInStock
                              ? Colors.green.withValues(alpha: 0.1)
                              : colorScheme.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(AppSpacing.pill),
                        ),
                        child: Text(
                          product.isInStock ? 'In Stock' : 'Out of Stock',
                          style: textTheme.labelSmall?.copyWith(
                            color: product.isInStock ? Colors.green : colorScheme.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.lg),

                  // Price
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total Price', style: textTheme.titleMedium),
                            Text(
                              priceCalc.formattedTotal,
                              style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '* Price as per today\'s ${product.metalType} rate',
                          style: textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 100.ms),

                  const SizedBox(height: AppSpacing.lg),

                  // Price breakdown
                  if (product.purity > 0)
                    PriceBreakdownCard(
                      metalWeight: product.weightGrams,
                      metalType: product.metalType,
                      purity: product.purity,
                      ratePerGram: rates.gold22kPerGram,
                      makingChargePercent: product.makingChargeValue,
                      stoneCharges: product.stoneCharges,
                    ).animate().fadeIn(delay: 200.ms),

                  const SizedBox(height: AppSpacing.lg),

                  // Size selector
                  if (product.availableSizes.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Select Size', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                        TextButton(
                          onPressed: () => _showSizeGuide(context),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.straighten, size: 16, color: goldColor),
                              const SizedBox(width: 4),
                              Text(
                                'Size Guide',
                                style: textTheme.labelLarge?.copyWith(
                                  color: goldColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: product.availableSizes.map((size) {
                        final isSelected = _selectedSize == size;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedSize = size),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.lg,
                              vertical: AppSpacing.md,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? goldColor.withValues(alpha: 0.15)
                                  : colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(AppSpacing.md),
                              border: Border.all(
                                color: isSelected ? goldColor : colorScheme.outlineVariant,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Text(
                              size,
                              style: textTheme.titleMedium?.copyWith(
                                color: isSelected ? goldColor : colorScheme.onSurface,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ).animate().fadeIn(delay: 300.ms),
                    const SizedBox(height: AppSpacing.lg),
                  ],

                  // Description
                  Text('Description', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    product.description,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.6,
                    ),
                    maxLines: _showFullDescription ? null : 3,
                    overflow: _showFullDescription ? null : TextOverflow.ellipsis,
                  ),
                  if (product.description.length > 150)
                    TextButton(
                      onPressed: () => setState(() => _showFullDescription = !_showFullDescription),
                      child: Text(_showFullDescription ? 'Show less' : 'Read more'),
                    ),

                  const SizedBox(height: AppSpacing.lg),

                  // Product details
                  _ProductDetailsSection(product: product),

                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context, product, priceCalc),
    );
  }

  Widget _buildBottomBar(BuildContext context, Product product, PriceCalculation priceCalc) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: SecondaryButton(
                text: 'Add to Cart',
                onPressed: product.isInStock
                    ? () {
                        ref.read(cartProvider.notifier).addToCart(
                              product,
                              size: _selectedSize ?? product.availableSizes.firstOrNull,
                            );
                        HapticFeedback.mediumImpact();
                        showAppSnackbar(
                          context,
                          message: '${product.name} added to cart',
                          type: AppSnackbarType.success,
                          actionLabel: 'View Cart',
                          action: () => context.push('/cart'),
                        );
                      }
                    : null,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: PrimaryButton(
                text: 'Buy Now',
                onPressed: product.isInStock
                    ? () {
                        ref.read(cartProvider.notifier).addToCart(
                              product,
                              size: _selectedSize ?? product.availableSizes.firstOrNull,
                            );
                        context.push('/checkout');
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSizeGuide(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SizeGuideModal(type: 'ring'),
      ),
    );
  }
}

class _ProductDetailsSection extends StatelessWidget {
  final Product product;

  const _ProductDetailsSection({required this.product});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Product Details', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: AppSpacing.md),
          _DetailRow(label: 'Metal Type', value: product.metalType),
          if (product.purity > 0) _DetailRow(label: 'Purity', value: '${product.purity}K'),
          _DetailRow(label: 'Weight', value: '${product.weightGrams}g'),
          _DetailRow(label: 'Category', value: product.category.toUpperCase()),
          if (product.isCustomizable) ...[
            Divider(height: AppSpacing.lg, color: colorScheme.outlineVariant),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: goldColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppSpacing.md),
              ),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: goldColor, size: 20),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Customizable',
                          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'This piece can be customized to your preferences',
                          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
          Text(value, style: textTheme.titleSmall),
        ],
      ),
    );
  }
}

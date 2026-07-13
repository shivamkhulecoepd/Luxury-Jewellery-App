import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/theme/app_spacing.dart';
import 'badges.dart';

/// Product card for grid/list views
class ProductCard extends StatefulWidget {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double? originalPrice;
  final String tier;
  final double rating;
  final int reviewCount;
  final bool isWishlisted;
  final VoidCallback? onTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onQuickViewTap;
  final bool showMakingCharges;

  const ProductCard({
    super.key,
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    this.originalPrice,
    required this.tier,
    this.rating = 0,
    this.reviewCount = 0,
    this.isWishlisted = false,
    this.onTap,
    this.onWishlistTap,
    this.onQuickViewTap,
    this.showMakingCharges = true,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _wishlistAnimating = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image section
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  // Product image
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppSpacing.cardRadius),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: widget.imageUrl,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: (context, url) => Container(
                        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        child: Icon(
                          Icons.diamond_outlined,
                          color: colorScheme.onSurfaceVariant,
                          size: 40,
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),

                  // Tier badge
                  Positioned(
                    top: AppSpacing.sm,
                    left: AppSpacing.sm,
                    child: TierBadge(tier: widget.tier, small: true),
                  ),

                  // Action buttons
                  Positioned(
                    top: AppSpacing.xs,
                    right: AppSpacing.xs,
                    child: Column(
                      children: [
                        _WishlistButton(
                          isWishlisted: widget.isWishlisted,
                          isAnimating: _wishlistAnimating,
                          onTap: () {
                            setState(() => _wishlistAnimating = true);
                            widget.onWishlistTap?.call();
                            Future.delayed(const Duration(milliseconds: 300), () {
                              if (mounted) setState(() => _wishlistAnimating = false);
                            });
                          },
                        ),
                        if (widget.onQuickViewTap != null) ...[
                          const SizedBox(height: AppSpacing.xs),
                          _QuickViewButton(onTap: widget.onQuickViewTap!),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Info section
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.name,
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (widget.reviewCount > 0) ...[
                      const SizedBox(height: 4),
                      RatingStars(
                        rating: widget.rating,
                        reviewCount: widget.reviewCount,
                        size: 10,
                      ),
                    ],
                    const SizedBox(height: 4),
                    PriceDisplay(
                      price: widget.price,
                      originalPrice: widget.originalPrice,
                      showMakingChargesNote: widget.showMakingCharges,
                      large: false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 200.ms).scale(
          begin: const Offset(0.95, 0.95),
          end: const Offset(1, 1),
          duration: 200.ms,
        );
  }
}

class _WishlistButton extends StatelessWidget {
  final bool isWishlisted;
  final bool isAnimating;
  final VoidCallback onTap;

  const _WishlistButton({
    required this.isWishlisted,
    required this.isAnimating,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.surface.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        child: AnimatedScale(
          scale: isAnimating ? 1.3 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: Icon(
            isWishlisted ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            size: 20,
            color: isWishlisted ? Colors.red : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _QuickViewButton extends StatelessWidget {
  final VoidCallback onTap;

  const _QuickViewButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.surface.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.visibility_outlined,
          size: 20,
          color: colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Section header with optional "See all" action
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onSeeAllTap;
  final bool showSeeAll;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onSeeAllTap,
    this.showSeeAll = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
              ],
            ),
          ),
          if (showSeeAll && onSeeAllTap != null)
            TextButton(
              onPressed: onSeeAllTap,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'See all',
                    style: textTheme.labelMedium?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: colorScheme.primary,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

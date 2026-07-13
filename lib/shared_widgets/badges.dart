import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';
import '../core/theme/app_spacing.dart';

/// Tier badge for Premium/Signature/Essentials collections
class TierBadge extends StatelessWidget {
  final String tier;
  final bool small;

  const TierBadge({super.key, required this.tier, this.small = false});

  @override
  Widget build(BuildContext context) {
    final config = _getConfig(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? AppSpacing.sm : AppSpacing.md,
        vertical: small ? 2 : AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        gradient: config.gradient,
        borderRadius: BorderRadius.circular(AppSpacing.pill),
      ),
      child: Text(
        tier.toUpperCase(),
        style: (small ? AppTypography.caption : AppTypography.labelMedium)
            .copyWith(
              color: config.textColor,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
      ),
    );
  }

  _TierConfig _getConfig(BuildContext context) {
    switch (tier.toLowerCase()) {
      case 'premium':
        return _TierConfig(
          gradient: const LinearGradient(
            colors: [Color(0xFFD4AF6A), Color(0xFFB8963A)],
          ),
          textColor: AppColors.premiumBackground,
        );
      case 'signature':
        return _TierConfig(
          gradient: const LinearGradient(
            colors: [Color(0xFFC6963F), Color(0xFFE7C77C)],
          ),
          textColor: Colors.white,
        );
      case 'essentials':
        final colorScheme = Theme.of(context).colorScheme;
        return _TierConfig(
          gradient: LinearGradient(
            colors: [
              colorScheme.outline.withValues(alpha: 0.2),
              colorScheme.outline.withValues(alpha: 0.1),
            ],
          ),
          textColor: colorScheme.onSurface,
        );
      default:
        return _TierConfig(
          gradient: AppColors.goldGradient,
          textColor: Colors.white,
        );
    }
  }
}

class _TierConfig {
  final LinearGradient gradient;
  final Color textColor;

  _TierConfig({required this.gradient, required this.textColor});
}

/// Rating stars display
class RatingStars extends StatelessWidget {
  final double rating;
  final int reviewCount;
  final double size;
  final bool showCount;

  const RatingStars({
    super.key,
    required this.rating,
    this.reviewCount = 0,
    this.size = 14,
    this.showCount = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(5, (index) {
          final fillAmount = (rating - index).clamp(0.0, 1.0);
          return Icon(
            fillAmount >= 1
                ? Icons.star_rounded
                : fillAmount > 0
                ? Icons.star_half_rounded
                : Icons.star_outline_rounded,
            size: size,
            color: colorScheme.primary,
          );
        }),
        if (showCount && reviewCount > 0) ...[
          const SizedBox(width: AppSpacing.xs),
          Text('($reviewCount)', style: textTheme.labelSmall),
        ],
      ],
    );
  }
}

/// Price display with optional making charges note
class PriceDisplay extends StatelessWidget {
  final double price;
  final bool showMakingChargesNote;
  final bool large;
  final bool strikeThrough;
  final double? originalPrice;

  const PriceDisplay({
    super.key,
    required this.price,
    this.showMakingChargesNote = false,
    this.large = false,
    this.strikeThrough = false,
    this.originalPrice,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if (strikeThrough && originalPrice != null) ...[
              Flexible(
                child: Text(
                  '₹${_formatPrice(originalPrice!)}',
                  style:
                      (large
                              ? textTheme.bodyMedium
                              : textTheme.bodySmall)
                          ?.copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: colorScheme.onSurfaceVariant,
                          ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppSpacing.xs),
            ],
            Flexible(
              child: Text(
                '₹${_formatPrice(price)}',
                style:
                    (large
                            ? textTheme.titleLarge
                            : textTheme.bodyMedium)
                        ?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                          decoration: strikeThrough
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (showMakingChargesNote) ...[
              const SizedBox(width: 4),
              Text(
                '+ making\n  charges',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                  fontSize: 10,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ],
    );
  }

  String _formatPrice(double value) {
    // Always show actual price without K/L formatting
    if (value >= 1000) {
      // Use Indian number format with commas
      final str = value.toStringAsFixed(0);
      final buffer = StringBuffer();
      final length = str.length;
      for (var i = 0; i < length; i++) {
        if (i > 0 && (length - i) % 2 == 0 && (length - i) % 3 == 0) {
          buffer.write(',');
        }
        buffer.write(str[i]);
      }
      return buffer.toString();
    }
    return value.toStringAsFixed(0);
  }
}

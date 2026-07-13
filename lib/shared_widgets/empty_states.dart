import 'package:flutter/material.dart';
import '../core/theme/app_spacing.dart';
import 'buttons.dart';

/// Empty state view with illustration and CTA
class EmptyStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? ctaText;
  final VoidCallback? onCtaTap;
  final String? secondaryCtaText;
  final VoidCallback? onSecondaryCtaTap;

  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.ctaText,
    this.onCtaTap,
    this.secondaryCtaText,
    this.onSecondaryCtaTap,
  });

  /// Pre-built empty states for common scenarios
  factory EmptyStateView.cart({VoidCallback? onBrowse}) {
    return EmptyStateView(
      icon: Icons.shopping_bag_outlined,
      title: 'Your cart is missing something sparkly',
      message: 'Explore our collections to find your perfect piece',
      ctaText: 'Start exploring',
      onCtaTap: onBrowse,
    );
  }

  factory EmptyStateView.wishlist({VoidCallback? onBrowse}) {
    return EmptyStateView(
      icon: Icons.favorite_outline_rounded,
      title: 'Your wishlist is empty',
      message: 'Save pieces you love and they\'ll appear here',
      ctaText: 'Explore collections',
      onCtaTap: onBrowse,
    );
  }

  factory EmptyStateView.orders({VoidCallback? onBrowse}) {
    return EmptyStateView(
      icon: Icons.receipt_long_outlined,
      title: 'No orders yet',
      message: 'Your completed purchases will appear here',
      ctaText: 'Start shopping',
      onCtaTap: onBrowse,
    );
  }

  factory EmptyStateView.search({VoidCallback? onClearFilters}) {
    return EmptyStateView(
      icon: Icons.search_off_outlined,
      title: 'No results found',
      message: 'Try adjusting your search or filters',
      ctaText: 'Clear filters',
      onCtaTap: onClearFilters,
    );
  }

  factory EmptyStateView.error({VoidCallback? onRetry}) {
    return EmptyStateView(
      icon: Icons.cloud_off_outlined,
      title: 'Something went wrong',
      message: 'We couldn\'t load this content. Please try again.',
      ctaText: 'Try again',
      onCtaTap: onRetry,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 64,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (ctaText != null && onCtaTap != null) ...[
              const SizedBox(height: AppSpacing.xl),
              SizedBox(
                width: 200,
                child: PrimaryButton(
                  text: ctaText!,
                  onPressed: onCtaTap,
                  fullWidth: true,
                ),
              ),
            ],
            if (secondaryCtaText != null && onSecondaryCtaTap != null) ...[
              const SizedBox(height: AppSpacing.xl),
              SecondaryButton(
                text: secondaryCtaText!,
                onPressed: onSecondaryCtaTap,
                fullWidth: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Error state with retry action
class ErrorStateView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorStateView({
    super.key,
    this.message = 'Something went wrong',
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: colorScheme.error,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacing.lg),
              TextButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Offline banner
class OfflineBanner extends StatelessWidget {
  final VoidCallback? onRetry;

  const OfflineBanner({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      color: colorScheme.error,
      child: Row(
        children: [
          Icon(
            Icons.wifi_off,
            size: 16,
            color: colorScheme.onError,
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'You\'re offline',
              style: textTheme.bodySmall?.copyWith(color: colorScheme.onError),
            ),
          ),
          if (onRetry != null)
            GestureDetector(
              onTap: onRetry,
              child: Text(
                'Retry',
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

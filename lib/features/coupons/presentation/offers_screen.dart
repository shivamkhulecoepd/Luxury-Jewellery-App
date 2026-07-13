import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class OffersCouponsScreen extends StatelessWidget {
  const OffersCouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Offers & Coupons'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        children: [
          // Available Coupons
          Text('Available Coupons', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          _CouponCard(
            code: 'AURUM20',
            title: '20% Off on Orders Above ₹25,000',
            description: 'Valid till Dec 31, 2026',
            discount: '20%',
            minOrder: '₹25,000',
          ),
          _CouponCard(
            code: 'WELCOME10',
            title: '₹500 Off on First Order',
            description: 'New users only',
            discount: '₹500',
            minOrder: 'No minimum',
          ),
          _CouponCard(
            code: 'GOLDSALE15',
            title: '15% Off on Gold Jewellery',
            description: 'Selected premium items',
            discount: '15%',
            minOrder: '₹15,000',
            isExpired: false,
          ),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Promo Banner
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            ),
            child: Row(
              children: [
                const Icon(Icons.local_offer, color: Colors.white, size: 40),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Festive Season Sale', style: textTheme.titleMedium?.copyWith(color: Colors.white)),
                      Text('Up to 30% off on selected items', style: textTheme.bodySmall?.copyWith(color: Colors.white70)),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, color: Colors.white),
              ],
            ),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          
          // Bank Offers
          Text('Bank Offers', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),
          _BankOfferCard(
            bank: 'HDFC Bank',
            offer: '10% off up to ₹3,000 on orders above ₹20,000',
            validTill: 'Dec 31, 2026',
          ),
          _BankOfferCard(
            bank: 'ICICI Bank',
            offer: 'Flat 5% cashback on all purchases',
            validTill: 'Dec 31, 2026',
          ),
          _BankOfferCard(
            bank: 'SBI Cards',
            offer: 'Extra 5% off with EMI',
            validTill: 'Dec 31, 2026',
          ),
        ],
      ),
    );
  }
}

class _CouponCard extends StatelessWidget {
  final String code;
  final String title;
  final String description;
  final String discount;
  final String minOrder;
  final bool isExpired;

  const _CouponCard({
    required this.code,
    required this.title,
    required this.description,
    required this.discount,
    required this.minOrder,
    this.isExpired = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(
          color: isExpired ? colorScheme.outline : colorScheme.primary,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isExpired ? colorScheme.surfaceContainerHighest : colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.local_offer,
                    color: isExpired ? colorScheme.onSurfaceVariant : colorScheme.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: textTheme.titleSmall),
                      Text(description, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                    ],
                  ),
                ),
                if (!isExpired)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      discount,
                      style: textTheme.titleSmall?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.bold),
                    ),
                  ),
              ],
            ),
          ),
          Divider(height: 1, color: colorScheme.outlineVariant),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      code,
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    Text('Min order: $minOrder', style: textTheme.bodySmall),
                  ],
                ),
                if (!isExpired)
                  IntrinsicWidth(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                      ),
                      child: const Text('Apply'),
                    ),
                  )
                else
                  Text(
                    'Expired',
                    style: textTheme.bodyMedium?.copyWith(color: colorScheme.error),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BankOfferCard extends StatelessWidget {
  final String bank;
  final String offer;
  final String validTill;

  const _BankOfferCard({
    required this.bank,
    required this.offer,
    required this.validTill,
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
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                bank[0],
                style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(bank, style: textTheme.titleSmall),
                Text(offer, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                Text('Valid till $validTill', style: textTheme.labelSmall?.copyWith(color: colorScheme.primary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

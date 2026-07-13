import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class GoldSavingsSchemeScreen extends StatelessWidget {
  const GoldSavingsSchemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Gold Savings Scheme'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Active Scheme Card
            InkWell(
              onTap: () => context.push('/scheme/GS001'),
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  gradient: AppColors.goldGradient,
                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Scheme #GS001', style: textTheme.titleMedium?.copyWith(color: Colors.white)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Active', style: textTheme.labelSmall?.copyWith(color: Colors.white)),
                              const SizedBox(width: 4),
                              const Icon(Icons.chevron_right, color: Colors.white, size: 14),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _SchemeStat(label: 'Monthly\nContribution', value: '₹5,000'),
                        _SchemeStat(label: 'Months\nCompleted', value: '8/12'),
                        _SchemeStat(label: 'Gold\nAccumulated', value: '4.2g'),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    LinearProgressIndicator(
                      value: 0.67,
                      backgroundColor: Colors.white.withValues(alpha: 0.3),
                      color: Colors.white,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Maturity in 4 months',
                      style: textTheme.bodySmall?.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            
            // How it works
            Text('How It Works', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _HowItWorksStep(
              number: '1',
              title: 'Choose Your Plan',
              description: 'Select monthly contribution from ₹2,000 to ₹50,000',
            ),
            _HowItWorksStep(
              number: '2',
              title: 'Save Monthly',
              description: 'Contribute for 11 months',
            ),
            _HowItWorksStep(
              number: '3',
              title: 'Get 12th Month Free',
              description: 'Receive 1 month FREE making charges on maturity',
            ),
            const SizedBox(height: AppSpacing.xl),
            
            // Plans
            Text('Available Plans', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _PlanCard(
              title: 'Starter',
              amount: '₹2,000/month',
              duration: '12 months',
              benefit: '4g Gold approx.',
              onTap: () => context.push('/scheme/starter'),
            ),
            _PlanCard(
              title: 'Premium',
              amount: '₹5,000/month',
              duration: '12 months',
              benefit: '10g Gold approx.',
              isPopular: true,
              onTap: () => context.push('/scheme/premium'),
            ),
            _PlanCard(
              title: 'Elite',
              amount: '₹10,000/month',
              duration: '12 months',
              benefit: '20g Gold approx.',
              onTap: () => context.push('/scheme/elite'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SchemeStat extends StatelessWidget {
  final String label;
  final String value;

  const _SchemeStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}

class _HowItWorksStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _HowItWorksStep({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(number, style: textTheme.labelLarge?.copyWith(color: colorScheme.onPrimaryContainer)),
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
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  final String title;
  final String amount;
  final String duration;
  final String benefit;
  final bool isPopular;
  final VoidCallback? onTap;

  const _PlanCard({
    required this.title,
    required this.amount,
    required this.duration,
    required this.benefit,
    this.isPopular = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(
            color: isPopular ? colorScheme.primary : colorScheme.outlineVariant,
            width: isPopular ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title, style: textTheme.titleSmall),
                      if (isPopular) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text('Popular', style: textTheme.labelSmall?.copyWith(color: colorScheme.onPrimary)),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(amount, style: textTheme.headlineSmall?.copyWith(color: colorScheme.primary)),
                  Text('$duration • $benefit', style: textTheme.bodySmall),
                ],
              ),
            ),
            IntrinsicWidth(
              child: OutlinedButton(
                onPressed: onTap,
                child: const Text('Join'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

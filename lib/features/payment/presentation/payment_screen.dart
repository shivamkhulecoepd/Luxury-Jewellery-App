import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared_widgets/buttons.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _isProcessing = false;

  void _processPayment() async {
    setState(() => _isProcessing = true);
    // Simulate payment processing
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.go('/payment/result?success=true');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Payment'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: goldColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.lock_outline,
                  size: 48,
                  color: goldColor,
                ),
              ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),

              const SizedBox(height: AppSpacing.xl),

              Text(
                'Secure Payment',
                style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: AppSpacing.md),

              Text(
                'Your payment is being processed securely.\nPlease do not close this screen.',
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: AppSpacing.xxl),

              if (_isProcessing) ...[
                SizedBox(
                  width: 200,
                  child: LinearProgressIndicator(
                    backgroundColor: colorScheme.outlineVariant,
                    valueColor: AlwaysStoppedAnimation(goldColor),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Processing...',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ] else
                PrimaryButton(
                  text: 'Pay Now',
                  width: 200,
                  onPressed: _processPayment,
                ).animate().fadeIn(delay: 400.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class PaymentResultScreen extends StatelessWidget {
  final bool success;

  const PaymentResultScreen({super.key, required this.success});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success/Failure icon
              Container(
                padding: const EdgeInsets.all(AppSpacing.xl),
                decoration: BoxDecoration(
                  color: success
                      ? Colors.green.withValues(alpha: 0.1)
                      : colorScheme.error.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  success ? Icons.check_circle_outline : Icons.error_outline,
                  size: 80,
                  color: success ? Colors.green : colorScheme.error,
                ),
              ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),

              const SizedBox(height: AppSpacing.xl),

              // Title
              Text(
                success ? 'Order Placed!' : 'Payment Failed',
                style: textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 300.ms),

              const SizedBox(height: AppSpacing.md),

              // Subtitle
              Text(
                success
                    ? 'Thank you for your purchase.\nYour order has been confirmed.'
                    : 'Something went wrong.\nPlease try again.',
                style: textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms),

              if (success) ...[
                const SizedBox(height: AppSpacing.lg),

                // Order number
                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(AppSpacing.md),
                    border: Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.receipt_outlined, color: goldColor),
                      const SizedBox(width: AppSpacing.sm),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order Number', style: textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                          Text(
                            'AUR${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 500.ms),

                const SizedBox(height: AppSpacing.md),

                // Expected delivery
                Text(
                  'Expected delivery: ${_getExpectedDate()}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ).animate().fadeIn(delay: 600.ms),
              ],

              const Spacer(),

              // Actions
              PrimaryButton(
                text: success ? 'Track Order' : 'Try Again',
                onPressed: () {
                  if (success) {
                    context.go('/orders');
                  } else {
                    context.go('/payment');
                  }
                },
              ).animate().fadeIn(delay: 700.ms),

              const SizedBox(height: AppSpacing.md),

              GoldTextButton(
                text: 'Continue Shopping',
                onPressed: () => context.go('/home'),
              ).animate().fadeIn(delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }

  String _getExpectedDate() {
    final date = DateTime.now().add(const Duration(days: 7));
    return '${date.day}/${date.month}/${date.year}';
  }
}

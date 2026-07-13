import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared_widgets/snackbar.dart';

class SchemeDetailScreen extends StatelessWidget {
  final String schemeId;

  const SchemeDetailScreen({super.key, required this.schemeId});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Simulated scheme data
    final scheme = _getScheme(schemeId);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Scheme Details'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.xl),
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
              ),
              child: Column(
                children: [
                  const Icon(Icons.savings, size: 60, color: Colors.white),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    scheme['name'] ?? 'Gold Savings Scheme',
                    style: textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    scheme['subtitle'] ?? '',
                    style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // Progress Card
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Amount Paid', style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                            Text(
                              '₹${scheme['paid']}',
                              style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('Target Amount', style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                            Text(
                              '₹${scheme['target']}',
                              style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                      child: LinearProgressIndicator(
                        value: (scheme['paid'] as int) / (scheme['target'] as int),
                        minHeight: 10,
                        backgroundColor: colorScheme.outline,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      '${((scheme['paid'] as int) / (scheme['target'] as int) * 100).toStringAsFixed(0)}% Complete',
                      style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),

            // Scheme Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Scheme Details', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.md),
                  
                  _DetailRow(label: 'Scheme Duration', value: scheme['duration'] ?? ''),
                  _DetailRow(label: 'Monthly Contribution', value: '₹${scheme['monthly']}'),
                  _DetailRow(label: 'Gold Weight', value: '${scheme['weight']}g'),
                  _DetailRow(label: 'Start Date', value: scheme['startDate'] ?? ''),
                  _DetailRow(label: 'Maturity Date', value: scheme['endDate'] ?? ''),
                  _DetailRow(label: 'Making Charges', value: scheme['makingCharges'] ?? ''),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // Payment History
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Payment History', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              itemBuilder: (context, index) {
                final payment = _getPaymentHistory(index);
                return _PaymentHistoryTile(
                  month: payment['month'] ?? '',
                  amount: payment['amount'] ?? '',
                  date: payment['date'] ?? '',
                  status: payment['status'] ?? '',
                );
              },
            ),

            const SizedBox(height: AppSpacing.xl),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: FilledButton.icon(
                      onPressed: () {
                        _showPayNowDialog(context);
                      },
                      icon: const Icon(Icons.payment),
                      label: const Text('Pay This Month'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.history),
                      label: const Text('View Full History'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getScheme(String id) {
    // Simulated data
    return {
      'name': '12-Month Gold Savings',
      'subtitle': 'Save gold monthly, get best value at maturity',
      'paid': 45000,
      'target': 120000,
      'duration': '12 Months',
      'monthly': 10000,
      'weight': 10.5,
      'startDate': '15 Jan 2025',
      'endDate': '15 Jan 2026',
      'makingCharges': '₹500/gram waived',
    };
  }

  Map<String, dynamic> _getPaymentHistory(int index) {
    final months = ['Jan 2025', 'Feb 2025', 'Mar 2025', 'Apr 2025', 'May 2025', 'Jun 2025'];
    final dates = ['15 Jan', '15 Feb', '15 Mar', '15 Apr', '15 May', '15 Jun'];
    final amounts = ['₹10,000', '₹10,000', '₹10,000', '₹5,000', '₹10,000', '₹5,000'];
    final statuses = ['Completed', 'Completed', 'Completed', 'Completed', 'Pending', 'Upcoming'];

    return {
      'month': months[index],
      'date': dates[index],
      'amount': amounts[index],
      'status': statuses[index],
    };
  }

  void _showPayNowDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pay Monthly Contribution'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '₹10,000',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const Text('This month\'s gold savings contribution'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              showAppSnackbar(
                context,
                message: 'Payment successful!',
                type: AppSnackbarType.success,
              );
            },
            child: const Text('Pay Now'),
          ),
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
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant)),
          Text(value, style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _PaymentHistoryTile extends StatelessWidget {
  final String month;
  final String amount;
  final String date;
  final String status;

  const _PaymentHistoryTile({
    required this.month,
    required this.amount,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isCompleted = status == 'Completed';

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
        vertical: AppSpacing.xs,
      ),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isCompleted ? Colors.green.withValues(alpha: 0.1) : colorScheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(
              isCompleted ? Icons.check : Icons.schedule,
              color: isCompleted ? Colors.green : colorScheme.onSurfaceVariant,
              size: 20,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(month, style: textTheme.titleSmall),
                Text(date, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
              Text(
                status,
                style: textTheme.bodySmall?.copyWith(
                  color: isCompleted ? Colors.green : Colors.orange,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

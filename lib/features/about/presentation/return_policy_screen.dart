import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class ReturnPolicyScreen extends StatelessWidget {
  const ReturnPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Return & Exchange Policy'),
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
            // Header
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              ),
              child: Row(
                children: [
                  const Icon(Icons.verified, color: Colors.white, size: 40),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hassle-Free Returns',
                          style: textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'We want you to be 100% satisfied',
                          style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Return Window
            _PolicySection(
              title: 'Return Window',
              icon: Icons.schedule,
              content: '''You can return or exchange most items within 15 days of delivery for a full refund.

Special Items:
• Gold & Diamond Jewellery: 15 days
• Silver Jewellery: 7 days
• Personalized Items: Non-returnable
• Sale Items: As per specific promotion terms''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Eligibility
            _PolicySection(
              title: 'Return Eligibility',
              icon: Icons.check_circle,
              content: '''Items are eligible for return if they:

• Are unused and in original condition
• Include all original packaging and tags
• Have all certificates and documentation
• Are accompanied by the original receipt

Items that cannot be returned:
• Personalized or engraved items
• Items damaged due to misuse
• Earrings (hygiene reasons)
• Items bought on final sale''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Process
            _PolicySection(
              title: 'How to Return',
              icon: Icons.undo,
              steps: const [
                'Log in to your AURUM account',
                'Go to "My Orders" and select the item',
                'Click "Return/Exchange" and select reason',
                'Choose pickup or drop-off option',
                'Pack item with original packaging',
                'Hand over to delivery executive',
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Refund Process
            _PolicySection(
              title: 'Refund Process',
              icon: Icons.currency_rupee,
              content: '''Refund Timeline:
• After pickup: 5-7 business days
• Quality check: 2-3 business days
• Refund to original payment method

Refund Methods:
• Original payment card: 5-7 days
• UPI: 1-2 business days
• Bank transfer: 3-5 business days
• Store credit: Instant

Note: Shipping charges are non-refundable unless the return is due to our error.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Exchange
            _PolicySection(
              title: 'Exchange Policy',
              icon: Icons.swap_horiz,
              content: '''We offer free exchanges for:

• Different size (ring, bangle, chain)
• Different color variant
• Different product from same category

Exchange Process:
1. Initiate exchange request in app
2. Return current item
3. Select new item
4. Pay/receive price difference
5. Receive new item

Note: Price difference must be settled before dispatch.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Gold Exchange
            _PolicySection(
              title: 'Gold Exchange Program',
              icon: Icons.diamond,
              content: '''Exchange your old gold jewellery for new AURUM pieces:

• Up to 100% value of old gold accepted
• Old gold purity must be verified
• Making charges applicable on new purchase
• Certificate of authenticity provided

Process:
1. Visit nearest AURUM store
2. Get old gold evaluated
3. Choose your new jewellery
4. Pay the difference
5. Take home your new piece!''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Defective Items
            _PolicySection(
              title: 'Defective/Damaged Items',
              icon: Icons.report_problem,
              content: '''If you receive a defective or damaged item:

• Contact us within 48 hours of delivery
• Share photos of the damage
• We'll arrange free pickup
• Full refund or replacement offered
• Compensation for inconvenience provided

Manufacturing defects covered under warranty:
• Stone falling out (within 1 year)
• Clasp malfunction (within 1 year)
• Chain breakage (within 6 months)''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Cancellation
            _PolicySection(
              title: 'Order Cancellation',
              icon: Icons.cancel,
              content: '''You can cancel your order before it ships:

• Pre-shipping: Full refund instant
• During shipping: Refund after delivery

Cancellation Timeline:
• Standard orders: Up to 12 hours
• Custom orders: Up to 24 hours
• Festival sale orders: Up to 6 hours

Note: Orders shipped cannot be cancelled. Please use the return process instead.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            // Contact
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Need Help?', style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Icon(Icons.phone, color: colorScheme.primary),
                      const SizedBox(width: AppSpacing.sm),
                      Text('Toll Free: 1800-XXX-XXXX', style: textTheme.bodyMedium),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(Icons.email, color: colorScheme.primary),
                      const SizedBox(width: AppSpacing.sm),
                      Text('returns@aurumjewellers.com', style: textTheme.bodyMedium),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(Icons.chat, color: colorScheme.primary),
                      const SizedBox(width: AppSpacing.sm),
                      Text('Live chat available 9 AM - 9 PM', style: textTheme.bodyMedium),
                    ],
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
}

class _PolicySection extends StatelessWidget {
  final String title;
  final IconData icon;
  final String? content;
  final List<String>? steps;

  const _PolicySection({
    required this.title,
    required this.icon,
    this.content,
    this.steps,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: colorScheme.primary, size: 20),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (content != null)
            Text(
              content!,
              style: textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          if (steps != null)
            ...steps!.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${entry.key + 1}',
                          style: textTheme.labelSmall?.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        entry.value,
                        style: textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              );
            }),
        ],
      ),
    );
  }
}

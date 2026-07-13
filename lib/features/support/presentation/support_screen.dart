import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Help & Support'),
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
            // Contact Options
            Row(
              children: [
                Expanded(
                  child: _ContactCard(
                    icon: Icons.chat,
                    label: 'Chat',
                    subtitle: 'Reply in mins',
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _ContactCard(
                    icon: Icons.phone,
                    label: 'Call',
                    subtitle: '1800-XXX-XXXX',
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _ContactCard(
                    icon: Icons.email,
                    label: 'Email',
                    subtitle: '24 hours',
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // FAQs
            Text('Frequently Asked Questions', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _FaqItem(
              question: 'How do I track my order?',
              answer: 'You can track your order from the "My Orders" section. You\'ll receive tracking details via SMS and email once your order is shipped.',
            ),
            _FaqItem(
              question: 'What is your return policy?',
              answer: 'We offer a 15-day return policy for all items. Products must be in original condition with all certificates and packaging.',
            ),
            _FaqItem(
              question: 'How do I exchange my jewellery?',
              answer: 'Visit any of our stores with the original invoice and product. Exchange is subject to purity verification.',
            ),
            _FaqItem(
              question: 'Do you provide certificates?',
              answer: 'Yes, all our gold jewellery comes with BIS Hallmark certification. Diamond jewellery includes IGL/GIA certificates.',
            ),
            _FaqItem(
              question: 'What payment methods do you accept?',
              answer: 'We accept all major credit/debit cards, UPI, net banking, and EMI options. Cash on delivery available for orders under ₹50,000.',
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Quick Actions
            Text('Quick Actions', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _QuickActionTile(
              icon: Icons.receipt_long,
              title: 'Track My Order',
              subtitle: 'Enter order ID to track',
              onTap: () => context.push('/orders'),
            ),
            _QuickActionTile(
              icon: Icons.replay,
              title: 'Request Return/Exchange',
              subtitle: 'Within 15 days of delivery',
              onTap: () {},
            ),
            _QuickActionTile(
              icon: Icons.help_outline,
              title: 'Raise a Ticket',
              subtitle: 'Get support within 24 hours',
              onTap: () {},
            ),
            _QuickActionTile(
              icon: Icons.schedule,
              title: 'Book Appointment',
              subtitle: 'Visit our store',
              onTap: () {},
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Social Links
            Text('Connect With Us', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SocialIcon(icon: Icons.facebook, color: Colors.blue),
                _SocialIcon(icon: Icons.camera_alt, color: Colors.pink),
                _SocialIcon(icon: Icons.tag, color: Colors.black87),
                _SocialIcon(icon: Icons.play_circle_filled, color: Colors.red),
                _SocialIcon(icon: Icons.chat, color: Colors.green),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;

  const _ContactCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(label, style: textTheme.titleSmall),
          Text(subtitle, style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          )),
        ],
      ),
    );
  }
}

class _FaqItem extends StatelessWidget {
  final String question;
  final String answer;

  const _FaqItem({
    required this.question,
    required this.answer,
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
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: ExpansionTile(
        title: Text(question, style: textTheme.titleSmall),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              answer,
              style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: colorScheme.primary, size: 20),
        ),
        title: Text(title, style: textTheme.bodyLarge),
        subtitle: Text(subtitle, style: textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _SocialIcon({
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 24),
      ),
    );
  }
}

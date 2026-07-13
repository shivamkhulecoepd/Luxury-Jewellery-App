import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Privacy Policy'),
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
            _PolicySection(
              title: 'Last Updated',
              content: 'January 15, 2025',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Introduction',
              content: '''AURUM Jewellers ("we," "our," or "us") is committed to protecting your privacy. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile application and services.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Information We Collect',
              content: '''We collect information you provide directly to us, including:

• Personal information (name, email, phone number, address)
• Payment information (card details, UPI IDs)
• Order history and preferences
• Device information and usage data
• Location data (with your permission)
• Contact lists (for referral programs)''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'How We Use Your Information',
              content: '''We use the information we collect to:

• Process your orders and transactions
• Send you order confirmations and updates
• Provide customer support
• Personalize your shopping experience
• Send promotional communications (with your consent)
• Improve our services and app
• Comply with legal obligations''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Information Sharing',
              content: '''We may share your information with:

• Service providers (payment processors, delivery partners)
• Analytics partners
• Legal authorities (when required by law)
•Business partners (with your consent)

We do not sell your personal information to third parties.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Data Security',
              content: '''We implement appropriate technical and organizational measures to protect your personal information, including:

• Encryption of sensitive data
• Secure payment processing
• Regular security assessments
• Access controls and authentication''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Your Rights',
              content: '''You have the right to:

• Access your personal information
• Correct inaccurate data
• Request deletion of your data
• Opt out of marketing communications
• Withdraw consent
• Data portability

To exercise these rights, contact us at privacy@aurumjewellers.com.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Cookies & Tracking',
              content: '''We use cookies and similar technologies to:

• Remember your preferences
• Analyze app usage
• Deliver personalized content
• Improve user experience

You can manage your cookie preferences in app settings.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: "Children's Privacy",
              content: '''Our app is not intended for children under 18 years of age. We do not knowingly collect personal information from children.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Changes to This Policy',
              content: '''We may update this Privacy Policy from time to time. We will notify you of any changes by posting the new policy on this page and updating the "Last Updated" date.''',
            ),
            const SizedBox(height: AppSpacing.lg),
            
            _PolicySection(
              title: 'Contact Us',
              content: '''For questions about this Privacy Policy, contact us:

Email: privacy@aurumjewellers.com
Toll Free: 1800-XXX-XXXX
Address: AURUM Jewellers HQ, Mumbai, India''',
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
  final String content;

  const _PolicySection({
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          content,
          style: textTheme.bodyMedium?.copyWith(
            height: 1.6,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

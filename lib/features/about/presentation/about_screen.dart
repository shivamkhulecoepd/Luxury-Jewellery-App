import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('About Us'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppColors.goldGradient,
              ),
              child: const Icon(
                Icons.diamond_rounded,
                size: 50,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('AURUM Jewellers', style: textTheme.headlineMedium),
            Text(
              'Crafting Dreams Since 1985',
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // About Text
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              ),
              child: Column(
                children: [
                  _AboutParagraph(
                    text: 'AURUM, meaning gold in Latin, represents our commitment to purity and excellence. Founded in 1985, we have been serving generations of families with our exquisite jewellery collections.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _AboutParagraph(
                    text: 'Our master craftsmen blend traditional artistry with contemporary designs, creating pieces that celebrate every milestone - from weddings to anniversaries, from births to achievements.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _AboutParagraph(
                    text: 'Every piece of AURUM jewellery carries the trust of BIS Hallmark certification, ensuring you receive nothing but the finest quality gold and diamonds.',
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Stats
            Row(
              children: [
                _StatCard(number: '38+', label: 'Years of Excellence'),
                const SizedBox(width: AppSpacing.md),
                _StatCard(number: '50+', label: 'Stores Across India'),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                _StatCard(number: '1L+', label: 'Happy Customers'),
                const SizedBox(width: AppSpacing.md),
                _StatCard(number: '100%', label: 'BIS Hallmarked'),
              ],
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Values
            Text('Our Values', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _ValueCard(
              icon: Icons.verified,
              title: 'Purity',
              description: 'BIS Hallmark certification on every piece',
            ),
            _ValueCard(
              icon: Icons.handshake,
              title: 'Trust',
              description: 'Transparent pricing with lifetime exchange',
            ),
            _ValueCard(
              icon: Icons.design_services,
              title: 'Craftsmanship',
              description: 'Handcrafted by master artisans',
            ),
            _ValueCard(
              icon: Icons.headset_mic,
              title: 'Service',
              description: 'Dedicated customer support 24/7',
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Contact Info
            Text('Contact Us', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _ContactInfoTile(
              icon: Icons.phone,
              title: 'Toll Free',
              subtitle: '1800-XXX-XXXX',
            ),
            _ContactInfoTile(
              icon: Icons.email,
              title: 'Email',
              subtitle: 'support@aurumjewellers.com',
            ),
            _ContactInfoTile(
              icon: Icons.language,
              title: 'Website',
              subtitle: 'www.aurumjewellers.com',
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // App Version
            Text(
              'App Version 1.0.0',
              style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }
}

class _AboutParagraph extends StatelessWidget {
  final String text;

  const _AboutParagraph({required this.text});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Text(
      text,
      style: textTheme.bodyMedium?.copyWith(
        height: 1.6,
      ),
      textAlign: TextAlign.center,
    );
  }
}

class _StatCard extends StatelessWidget {
  final String number;
  final String label;

  const _StatCard({
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: AppColors.goldGradient,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: textTheme.headlineLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(color: Colors.white70),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ValueCard({
    required this.icon,
    required this.title,
    required this.description,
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: colorScheme.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleSmall),
                Text(
                  description,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _ContactInfoTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.labelMedium),
              Text(subtitle, style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.primary,
              )),
            ],
          ),
        ],
      ),
    );
  }
}

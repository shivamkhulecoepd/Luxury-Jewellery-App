import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/providers/providers.dart';
import '../../../shared_widgets/buttons.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          // Profile header with gradient
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: const BoxDecoration(
                gradient: AppColors.goldGradient,
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const SizedBox(height: AppSpacing.lg),
                    // Avatar
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: Center(
                        child: Text(
                          authState.user?.name.isNotEmpty == true 
                              ? authState.user!.name.substring(0, 1).toUpperCase() 
                              : 'G',
                          style: textTheme.displayLarge?.copyWith(
                            color: AppColors.goldStart,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      authState.user?.name ?? 'Guest User',
                      style: textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      authState.user?.phone ?? '',
                      style: textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    // Loyalty card
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(AppSpacing.md),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.diamond, color: Colors.white, size: 20),
                          const SizedBox(width: AppSpacing.sm),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Silver Member',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${authState.user?.loyaltyPoints ?? 0} points',
                                style: textTheme.bodySmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: AppSpacing.lg),
          ),

          // Menu items
          SliverList(
            delegate: SliverChildListDelegate([
              _MenuSection(
                title: 'My Account',
                items: [
                  _MenuItem(icon: Icons.shopping_bag_outlined, label: 'My Orders', onTap: () => context.push('/orders')),
                  _MenuItem(icon: Icons.favorite_outline, label: 'My Wishlist', onTap: () => context.go('/wishlist')),
                  _MenuItem(icon: Icons.location_on_outlined, label: 'Saved Addresses', onTap: () => context.push('/addresses')),
                  _MenuItem(icon: Icons.payment_outlined, label: 'Payment Methods', onTap: () => context.push('/payment-methods')),
                ],
              ),
              _MenuSection(
                title: 'Rewards & Benefits',
                items: [
                  _MenuItem(icon: Icons.card_giftcard, label: 'Loyalty Points', onTap: () => context.push('/loyalty')),
                  _MenuItem(icon: Icons.savings_outlined, label: 'Gold Savings Scheme', onTap: () => context.push('/scheme')),
                  _MenuItem(icon: Icons.local_offer_outlined, label: 'Offers & Coupons', onTap: () => context.push('/offers')),
                ],
              ),
              _MenuSection(
                title: 'Services',
                items: [
                  _MenuItem(icon: Icons.calendar_today_outlined, label: 'Book Appointment', onTap: () => context.push('/appointment')),
                  _MenuItem(icon: Icons.storefront_outlined, label: 'Store Locator', onTap: () => context.push('/stores')),
                  _MenuItem(icon: Icons.notifications_outlined, label: 'Notifications', onTap: () => context.push('/notifications')),
                ],
              ),
              _MenuSection(
                title: 'Support',
                items: [
                  _MenuItem(icon: Icons.help_outline, label: 'Help & Support', onTap: () => context.push('/support')),
                  _MenuItem(icon: Icons.policy_outlined, label: 'Return Policy', onTap: () => context.push('/return-policy')),
                  _MenuItem(icon: Icons.info_outline, label: 'About Us', onTap: () => context.push('/about')),
                ],
              ),
              _MenuSection(
                title: 'Settings',
                items: [
                  _MenuItem(icon: Icons.settings_outlined, label: 'Settings', onTap: () => context.push('/settings')),
                  _MenuItem(icon: Icons.privacy_tip_outlined, label: 'Privacy Policy', onTap: () => context.push('/privacy-policy')),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
                child: SecondaryButton(
                  text: 'Sign Out',
                  onPressed: () {
                    ref.read(authProvider.notifier).logout();
                    context.go('/onboarding');
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
            ]),
          ),
        ],
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _MenuSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.screenHorizontal,
            vertical: AppSpacing.sm,
          ),
          child: Text(
            title,
            style: textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(AppSpacing.md),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(AppSpacing.md),
            clipBehavior: Clip.none,
            child: Column(
              children: items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                return Column(
                  children: [
                    item,
                    if (index < items.length - 1)
                      Divider(height: 1, indent: 56, color: colorScheme.outlineVariant),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      leading: Icon(icon, color: colorScheme.primary),
      title: Text(label, style: textTheme.bodyLarge),
      trailing: Icon(
        Icons.chevron_right,
        color: colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}

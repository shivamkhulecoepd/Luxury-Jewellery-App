import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        children: [
          _NotificationSection(
            title: 'Order Updates',
            children: [
              _NotificationTile(
                title: 'Order Confirmation',
                subtitle: 'Get notified when order is placed',
                value: true,
              ),
              _NotificationTile(
                title: 'Shipment Updates',
                subtitle: 'Tracking and delivery status',
                value: true,
              ),
              _NotificationTile(
                title: 'Delivery Reminder',
                subtitle: 'Reminder before delivery',
                value: false,
              ),
            ],
          ),
          _NotificationSection(
            title: 'Promotions',
            children: [
              _NotificationTile(
                title: 'Offers & Deals',
                subtitle: 'New offers and discounts',
                value: true,
              ),
              _NotificationTile(
                title: 'New Arrivals',
                subtitle: 'Latest collection announcements',
                value: false,
              ),
              _NotificationTile(
                title: 'Festival Sales',
                subtitle: 'Special festival offers',
                value: true,
              ),
            ],
          ),
          _NotificationSection(
            title: 'Account',
            children: [
              _NotificationTile(
                title: 'Price Drop Alerts',
                subtitle: 'When wishlist items go on sale',
                value: true,
              ),
              _NotificationTile(
                title: 'Loyalty Points',
                subtitle: 'Points earned and redeemed',
                value: true,
              ),
              _NotificationTile(
                title: 'Security Alerts',
                subtitle: 'Login and account changes',
                value: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NotificationSection extends StatelessWidget {
  final String title;
  final List<_NotificationTile> children;

  const _NotificationSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Text(
            title,
            style: textTheme.titleMedium,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            border: Border.all(color: colorScheme.outlineVariant),
          ),
          child: Column(
            children: children.asMap().entries.map((entry) {
              final index = entry.key;
              final child = entry.value;
              return Column(
                children: [
                  child,
                  if (index < children.length - 1)
                    Divider(height: 1, indent: 16, endIndent: 16, color: colorScheme.outlineVariant),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;

  const _NotificationTile({
    required this.title,
    required this.subtitle,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.bodyLarge),
                Text(subtitle, style: textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                )),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            onChanged: (v) {},
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';

class StoreLocatorScreen extends StatelessWidget {
  const StoreLocatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Store Locator'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.my_location),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by city or area...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.tune),
                  onPressed: () {},
                ),
              ),
            ),
          ),
          
          // Store List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenHorizontal),
              itemCount: 5,
              itemBuilder: (context, index) {
                return _StoreCard(
                  name: _stores[index]['name']!,
                  address: _stores[index]['address']!,
                  city: _stores[index]['city']!,
                  phone: _stores[index]['phone']!,
                  timing: _stores[index]['timing']!,
                  isOpen: index < 3,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  static const _stores = [
    {
      'name': 'AURUM - Koramangala',
      'address': '123 Main Street, 4th Block',
      'city': 'Bangalore, Karnataka',
      'phone': '+91 80 4567 8900',
      'timing': '10:00 AM - 8:00 PM',
    },
    {
      'name': 'AURUM - Indiranagar',
      'address': '456 100 Feet Road',
      'city': 'Bangalore, Karnataka',
      'phone': '+91 80 4567 8901',
      'timing': '10:00 AM - 8:00 PM',
    },
    {
      'name': 'AURUM - MG Road',
      'address': '789 Brigade Road',
      'city': 'Bangalore, Karnataka',
      'phone': '+91 80 4567 8902',
      'timing': '10:00 AM - 9:00 PM',
    },
    {
      'name': 'AURUM - Whitefield',
      'address': '123 Phoenix Marketcity',
      'city': 'Bangalore, Karnataka',
      'phone': '+91 80 4567 8903',
      'timing': '11:00 AM - 9:00 PM',
    },
    {
      'name': 'AURUM - Jayanagar',
      'address': '456 4th Block',
      'city': 'Bangalore, Karnataka',
      'phone': '+91 80 4567 8904',
      'timing': '10:30 AM - 8:30 PM',
    },
  ];
}

class _StoreCard extends StatelessWidget {
  final String name;
  final String address;
  final String city;
  final String phone;
  final String timing;
  final bool isOpen;

  const _StoreCard({
    required this.name,
    required this.address,
    required this.city,
    required this.phone,
    required this.timing,
    required this.isOpen,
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
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(name, style: textTheme.titleSmall),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isOpen ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        isOpen ? 'Open' : 'Closed',
                        style: textTheme.labelSmall?.copyWith(
                          color: isOpen ? Colors.green : Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        '$address, $city',
                        style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    const Icon(Icons.phone_outlined, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(phone, style: textTheme.bodySmall?.copyWith(color: colorScheme.primary)),
                    const Spacer(),
                    const Icon(Icons.access_time, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(timing, style: textTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          Divider(height: 1, color: colorScheme.outlineVariant),
          Row(
            children: [
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.directions, size: 18),
                  label: const Text('Directions'),
                ),
              ),
              Container(width: 1, height: 24, color: colorScheme.outlineVariant),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.call, size: 18),
                  label: const Text('Call'),
                ),
              ),
              Container(width: 1, height: 24, color: colorScheme.outlineVariant),
              Expanded(
                child: TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: const Text('Book'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

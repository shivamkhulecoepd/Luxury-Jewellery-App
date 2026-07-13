import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared_widgets/snackbar.dart';

class BookAppointmentScreen extends StatelessWidget {
  const BookAppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Book Appointment'),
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
            // Service Type
            Text('Select Service', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _ServiceChip(label: 'Browse Collection', icon: Icons.diamond_outlined, isSelected: true),
                _ServiceChip(label: 'Custom Design', icon: Icons.design_services_outlined),
                _ServiceChip(label: 'Jewellery Care', icon: Icons.cleaning_services_outlined),
                _ServiceChip(label: 'Gold Exchange', icon: Icons.currency_exchange),
              ],
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Preferred Date
            Text('Preferred Date', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 14,
                itemBuilder: (context, index) {
                  final date = DateTime.now().add(Duration(days: index));
                  final isSelected = index == 0;
                  return _DateCard(
                    day: _getDayName(date.weekday),
                    date: date.day.toString(),
                    month: _getMonthAbbr(date.month),
                    isSelected: isSelected,
                  );
                },
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Preferred Time
            Text('Preferred Time', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _TimeSlot(label: '10:00 AM', isSelected: true),
                _TimeSlot(label: '11:00 AM'),
                _TimeSlot(label: '12:00 PM'),
                _TimeSlot(label: '2:00 PM'),
                _TimeSlot(label: '3:00 PM'),
                _TimeSlot(label: '4:00 PM'),
                _TimeSlot(label: '5:00 PM'),
                _TimeSlot(label: '6:00 PM'),
              ],
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Store Selection
            Text('Select Store', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            _StoreCard(
              name: 'AURUM - Koramangala',
              address: '123 Main Street, Koramangala, Bangalore',
              distance: '2.5 km',
              isSelected: true,
            ),
            _StoreCard(
              name: 'AURUM - Indiranagar',
              address: '456 100 Feet Road, Indiranagar, Bangalore',
              distance: '4.8 km',
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            // Notes
            Text('Additional Notes', style: textTheme.titleMedium),
            const SizedBox(height: AppSpacing.md),
            TextField(
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Any specific requirements or preferences...',
              ),
            ),
            
            const SizedBox(height: AppSpacing.xl),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showAppSnackbar(
                    context,
                    message: 'Appointment booked successfully!',
                    type: AppSnackbarType.success,
                  );
                  context.pop();
                },
                child: const Text('Book Appointment'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDayName(int weekday) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[weekday - 1];
  }

  String _getMonthAbbr(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[month - 1];
  }
}

class _ServiceChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;

  const _ServiceChip({
    required this.label,
    required this.icon,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      selected: isSelected,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 4),
          Text(label),
        ],
      ),
      onSelected: (s) {},
    );
  }
}

class _DateCard extends StatelessWidget {
  final String day;
  final String date;
  final String month;
  final bool isSelected;

  const _DateCard({
    required this.day,
    required this.date,
    required this.month,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: 60,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: isSelected ? colorScheme.primary : colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.white70 : colorScheme.onSurfaceVariant,
            ),
          ),
          Text(
            date,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : colorScheme.onSurface,
            ),
          ),
          Text(
            month,
            style: TextStyle(
              fontSize: 10,
              color: isSelected ? Colors.white70 : colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeSlot extends StatelessWidget {
  final String label;
  final bool isSelected;

  const _TimeSlot({
    required this.label,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (s) {},
    );
  }
}

class _StoreCard extends StatelessWidget {
  final String name;
  final String address;
  final String distance;
  final bool isSelected;

  const _StoreCard({
    required this.name,
    required this.address,
    required this.distance,
    this.isSelected = false,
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
        border: Border.all(
          color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.store, color: colorScheme.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: textTheme.titleSmall),
                Text(address, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
          Column(
            children: [
              Text(distance, style: textTheme.labelSmall?.copyWith(color: colorScheme.primary)),
              if (isSelected)
                Icon(Icons.check_circle, color: colorScheme.primary, size: 20),
            ],
          ),
        ],
      ),
    );
  }
}

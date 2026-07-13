import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

class CategoryChips extends StatelessWidget {
  final List<Map<String, dynamic>> categories;
  final Function(Map<String, dynamic>) onCategoryTap;

  const CategoryChips({
    super.key,
    required this.categories,
    required this.onCategoryTap,
  });

  IconData _getIcon(String iconName) {
    switch (iconName) {
      case 'rings':
        return Icons.diamond_outlined;
      case 'necklaces':
        return Icons.circle_outlined;
      case 'earrings':
        return Icons.star_outline;
      case 'bangles':
        return Icons.radio_button_unchecked;
      case 'bracelets':
        return Icons.pan_tool_outlined;
      case 'pendants':
        return Icons.pentagon_outlined;
      case 'mangalsutra':
        return Icons.remove;
      case 'mens':
        return Icons.male;
      default:
        return Icons.diamond_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenHorizontal,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return Padding(
            padding: EdgeInsets.only(
              right: index < categories.length - 1 ? AppSpacing.md : 0,
            ),
            child: GestureDetector(
              onTap: () => onCategoryTap(category),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colorScheme.surface,
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Icon(
                      _getIcon(category['icon']),
                      color: colorScheme.primary,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    category['name'],
                    style: textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

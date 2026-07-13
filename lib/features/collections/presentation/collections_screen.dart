import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/providers/providers.dart';
import '../../../core/providers/wishlist_provider.dart';
import '../../../data/models/models.dart';
import '../../../shared_widgets/product_card.dart';
import '../../../shared_widgets/navigation.dart';
import '../../../shared_widgets/empty_states.dart';

class CollectionsScreen extends ConsumerStatefulWidget {
  final String? initialTier;
  final String? initialCategory;
  final String? initialCollection;

  const CollectionsScreen({
    super.key,
    this.initialTier,
    this.initialCategory,
    this.initialCollection,
  });

  @override
  ConsumerState<CollectionsScreen> createState() => _CollectionsScreenState();
}

class _CollectionsScreenState extends ConsumerState<CollectionsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String? _selectedCategory;
  double? _minPrice;
  double? _maxPrice;
  String _sortBy = 'popularity';
  bool _isGridView = true;
  bool _initialized = false;

  final List<String> _tiers = ['All', 'Premium', 'Signature', 'Essentials'];
  final List<String> _categories = [
    'All',
    'Rings',
    'Necklaces',
    'Earrings',
    'Bangles',
    'Bracelets',
    'Pendants'
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tiers.length, vsync: this);
    _tabController.addListener(_onTierChanged);
    
    // Apply initial filters from URL parameters
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_initialized) {
        _initialized = true;
        _applyUrlFilters();
      }
    });
  }

  void _applyUrlFilters() {
    setState(() {
      // Set initial tier tab
      if (widget.initialTier != null && widget.initialTier!.isNotEmpty) {
        final tierIndex = _tiers.indexWhere(
          (t) => t.toLowerCase() == widget.initialTier!.toLowerCase(),
        );
        if (tierIndex >= 0) {
          _tabController.index = tierIndex;
        }
      }
      
      // Set initial category
      if (widget.initialCategory != null && widget.initialCategory!.isNotEmpty) {
        _selectedCategory = widget.initialCategory!;
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onTierChanged() {
    if (_tabController.indexIsChanging) return;
    setState(() {});
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _FilterBottomSheet(
        categories: _categories,
        selectedCategory: _selectedCategory,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        sortBy: _sortBy,
        onApply: (category, min, max, sort) {
          setState(() {
            _selectedCategory = category == 'All' ? null : category;
            _minPrice = min;
            _maxPrice = max;
            _sortBy = sort;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final goldColor = colorScheme.primary;
    
    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Collections'),
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _isGridView = !_isGridView),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: _showFilterSheet,
          ),
          CartIcon(
            count: ref.watch(cartItemCountProvider),
            onTap: () => context.push('/cart'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: goldColor,
          unselectedLabelColor: colorScheme.onSurfaceVariant,
          indicatorColor: goldColor,
          indicatorWeight: 3,
          tabAlignment: TabAlignment.center,
          tabs: _tiers.map((tier) => Tab(text: tier)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _tiers.map((tier) {
          final tierFilter = tier == 'All' ? null : tier.toLowerCase();
          return _ProductGrid(
            tier: tierFilter,
            category: _selectedCategory,
            collectionId: widget.initialCollection,
            minPrice: _minPrice,
            maxPrice: _maxPrice,
            sortBy: _sortBy,
            isGridView: _isGridView,
          );
        }).toList(),
      ),
    );
  }
}

class _ProductGrid extends ConsumerWidget {
  final String? tier;
  final String? category;
  final String? collectionId;
  final double? minPrice;
  final double? maxPrice;
  final String sortBy;
  final bool isGridView;

  const _ProductGrid({
    this.tier,
    this.category,
    this.collectionId,
    this.minPrice,
    this.maxPrice,
    required this.sortBy,
    required this.isGridView,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var products = ref.watch(productsProvider);

    // Apply tier filter
    if (tier != null) {
      final tierEnum = ProductTierExtension.fromString(tier!);
      products = products.where((p) => p.tier == tierEnum).toList();
    }

    // Apply category filter (category can be ID like 'rings' or title like 'Rings')
    {
      final cat = category;
      if (cat != null && cat.isNotEmpty) {
        final catLower = cat.toLowerCase();
        if (catLower != 'all') {
          products = products
              .where((p) => p.category.toLowerCase() == catLower)
              .toList();
        }
      }
    }

    // Apply collection filter
    if (collectionId != null && collectionId!.isNotEmpty) {
      products = _filterByCollection(products, collectionId!);
    }

    // Sort
    switch (sortBy) {
      case 'price_low':
        products.sort((a, b) => a.basePrice.compareTo(b.basePrice));
        break;
      case 'price_high':
        products.sort((a, b) => b.basePrice.compareTo(a.basePrice));
        break;
      case 'newest':
        products.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      default:
        products.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    }

    if (products.isEmpty) {
      return EmptyStateView.search(onClearFilters: () {});
    }

    if (isGridView) {
      return GridView.builder(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.57.h,
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            id: product.id,
            name: product.name,
            imageUrl: product.primaryImage,
            price: product.basePrice,
            tier: product.tier.displayName,
            rating: product.rating,
            reviewCount: product.reviewCount,
            isWishlisted: ref.watch(isInWishlistProvider(product.id)),
            onTap: () => context.push('/product/${product.id}'),
            onWishlistTap: () {
              ref.read(wishlistProvider.notifier).toggleWishlist(product);
            },
          );
        },
      );
    } else {
      return ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: _ProductListTile(
              product: product,
              isWishlisted: ref.watch(isInWishlistProvider(product.id)),
              onTap: () => context.push('/product/${product.id}'),
              onWishlistTap: () {
                ref.read(wishlistProvider.notifier).toggleWishlist(product);
              },
            ),
          );
        },
      );
    }
  }

  List<Product> _filterByCollection(List<Product> products, String collectionId) {
    switch (collectionId) {
      case 'wedding':
        // Filter for wedding collection - typically rings and necklaces
        return products.where((p) => 
          p.category.toLowerCase() == 'necklace' || 
          p.category.toLowerCase() == 'ring' ||
          p.tags.any((t) => t.toLowerCase().contains('wedding'))
        ).toList();
      case 'essentials':
        // Filter for everyday essentials - lighter weight items
        return products.where((p) => 
          p.weightGrams < 10 || 
          p.tags.any((t) => t.toLowerCase().contains('daily')) ||
          p.tags.any((t) => t.toLowerCase().contains('essentials'))
        ).toList();
      case 'sale':
        // Filter for sale items - featured items on sale
        return products.where((p) => p.isFeatured).toList();
      case 'trending':
        // Filter for trending - high review count
        return products.where((p) => p.reviewCount > 10).toList();
      default:
        return products;
    }
  }
}

class _ProductListTile extends StatelessWidget {
  final Product product;
  final bool isWishlisted;
  final VoidCallback onTap;
  final VoidCallback onWishlistTap;

  const _ProductListTile({
    required this.product,
    required this.isWishlisted,
    required this.onTap,
    required this.onWishlistTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.md),
              child: Image.network(
                product.primaryImage,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 100,
                  height: 100,
                  color: colorScheme.surfaceContainerHighest,
                  child: Icon(Icons.diamond_outlined, color: colorScheme.onSurfaceVariant),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(
                    product.tier.displayName,
                    style: textTheme.bodySmall?.copyWith(
                      color: goldColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '₹${product.basePrice.toStringAsFixed(0)}',
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: isWishlisted ? colorScheme.error : colorScheme.onSurfaceVariant,
              ),
              onPressed: onWishlistTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterBottomSheet extends StatefulWidget {
  final List<String> categories;
  final String? selectedCategory;
  final double? minPrice;
  final double? maxPrice;
  final String sortBy;
  final Function(String?, double?, double?, String) onApply;

  const _FilterBottomSheet({
    required this.categories,
    this.selectedCategory,
    this.minPrice,
    this.maxPrice,
    required this.sortBy,
    required this.onApply,
  });

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  late String? _selectedCategory;
  late double? _minPrice;
  late double? _maxPrice;
  late String _sortBy;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
    _minPrice = widget.minPrice;
    _maxPrice = widget.maxPrice;
    _sortBy = widget.sortBy;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Sort By', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              _SortChip('Popularity', 'popularity', _sortBy, (v) => setState(() => _sortBy = v)),
              _SortChip('Price: Low to High', 'price_low', _sortBy, (v) => setState(() => _sortBy = v)),
              _SortChip('Price: High to Low', 'price_high', _sortBy, (v) => setState(() => _sortBy = v)),
              _SortChip('Newest', 'newest', _sortBy, (v) => setState(() => _sortBy = v)),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Category', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            children: widget.categories.map((cat) {
              return ChoiceChip(
                label: Text(cat),
                selected: _selectedCategory == cat || (_selectedCategory == null && cat == 'All'),
                onSelected: (selected) {
                  setState(() => _selectedCategory = selected ? cat : null);
                },
                selectedColor: goldColor.withValues(alpha: 0.2),
                labelStyle: TextStyle(
                  color: _selectedCategory == cat || (_selectedCategory == null && cat == 'All')
                      ? goldColor
                      : colorScheme.onSurface,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton(
            onPressed: () => widget.onApply(_selectedCategory, _minPrice, _maxPrice, _sortBy),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, AppSpacing.buttonHeight),
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
            ),
            child: const Text('Apply Filters'),
          ),
        ],
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  final String label;
  final String value;
  final String current;
  final ValueChanged<String> onSelected;

  const _SortChip(this.label, this.value, this.current, this.onSelected);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;
    final isSelected = value == current;

    return GestureDetector(
      onTap: () => onSelected(value),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? goldColor.withValues(alpha: 0.15)
              : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.pill),
          border: Border.all(
            color: isSelected ? goldColor : colorScheme.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: isSelected ? goldColor : colorScheme.onSurface,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

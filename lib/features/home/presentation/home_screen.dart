import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../core/providers/wishlist_provider.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/providers/providers.dart';
import '../../../shared_widgets/navigation.dart';
import '../../../shared_widgets/product_card.dart';
import '../../../data/datasources/local/mock_data.dart';
import '../../../data/models/models.dart';
import 'widgets/banner_carousel.dart';
import 'widgets/category_chips.dart';
import 'widgets/collection_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final rates = ref.watch(liveRatesProvider);
    final products = ref.watch(productsProvider);
    final featured = ref.watch(featuredProductsProvider);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(liveRatesProvider.notifier).refresh();
          await Future.delayed(const Duration(milliseconds: 500));
        },
        color: goldColor,
        child: CustomScrollView(
          slivers: [
            // App bar
            SliverAppBar(
              floating: true,
              backgroundColor: colorScheme.surface,
              elevation: 0,
              toolbarHeight: 70,
              centerTitle: false,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    authState.user != null
                        ? 'Hello, ${authState.user!.name.split(' ').first}'
                        : 'Welcome',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    'AURUM Jewellers',
                    style: textTheme.titleLarge?.copyWith(
                      fontFamily: 'Playfair Display',
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              actions: [
                CartIcon(
                  count: ref.watch(cartItemCountProvider),
                  onTap: () => context.push('/cart'),
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
            ),

            // Live rates ticker
            SliverToBoxAdapter(
              child: RateTickerStrip(
                gold22kRate: rates.gold22kPerGram,
                gold24kRate: rates.gold24kPerGram,
                silverRate: rates.silverPerGram,
                lastUpdated: rates.lastUpdated,
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.md),
            ),

            // Banner carousel
            SliverToBoxAdapter(
              child: BannerCarousel(banners: MockData.banners),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.lg),
            ),

            // Categories
            SliverToBoxAdapter(
              child: CategoryChips(
                categories: MockData.categories,
                onCategoryTap: (category) {
                  context.push('/collections?category=${category['id']}');
                },
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.lg),
            ),

            // Collections
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                ),
                child: Text(
                  'Shop by Collection',
                  style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.md),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                  ),
                  children: [
                    CollectionCard(
                      title: 'Premium',
                      subtitle: 'Exquisite Craftsmanship',
                      gradient: LinearGradient(
                        colors: [
                          goldColor,
                          goldColor.withValues(alpha: 0.7),
                        ],
                      ),
                      accentColor: goldColor,
                      onTap: () => context.push('/collections?tier=premium'),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    CollectionCard(
                      title: 'Signature',
                      subtitle: 'Everyday Elegance',
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFF8F0), Color(0xFFFFF5E6)],
                      ),
                      accentColor: goldColor,
                      onTap: () => context.push('/collections?tier=signature'),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    CollectionCard(
                      title: 'Essentials',
                      subtitle: 'Affordable Beauty',
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF7F2EC), Color(0xFFEFE8E0)],
                      ),
                      accentColor: colorScheme.outline,
                      onTap: () => context.push('/collections?tier=essentials'),
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.xl),
            ),

            // New Arrivals
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'New Arrivals',
                subtitle: 'Fresh designs just for you',
                onSeeAllTap: () => context.push('/collections'),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                  ),
                  itemCount: products.take(5).length,
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < 4 ? AppSpacing.md : 0,
                      ),
                        child: SizedBox(
                        width: 180,
                        child: ProductCard(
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
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.md),
            ),

            // Featured Products
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Trending Now',
                subtitle: 'Most loved by our customers',
                onSeeAllTap: () => context.push('/collections'),
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                  ),
                  itemCount: featured.length,
                  itemBuilder: (context, index) {
                    final product = featured[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < featured.length - 1 ? AppSpacing.md : 0,
                      ),
                      child: SizedBox(
                        width: 180,
                        child: ProductCard(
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
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.xl),
            ),

            // Trust bar
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenHorizontal,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: goldColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _TrustItem(
                      icon: Icons.verified,
                      label: 'BIS\nHallmark',
                    ),
                    _TrustItem(
                      icon: Icons.currency_exchange,
                      label: 'Easy\nExchange',
                    ),
                    _TrustItem(
                      icon: Icons.security,
                      label: 'Secure\nPayment',
                    ),
                    _TrustItem(
                      icon: Icons.build,
                      label: 'Lifetime\nService',
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.xxl),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrustItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _TrustItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Column(
      children: [
        Icon(icon, color: goldColor, size: 24),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          textAlign: TextAlign.center,
          style: textTheme.labelSmall?.copyWith(
            fontWeight: FontWeight.w500,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }
}

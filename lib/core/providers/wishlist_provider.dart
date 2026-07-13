import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/models.dart';

/// Wishlist state
class WishlistState {
  final List<WishlistItem> items;
  final bool isLoading;

  const WishlistState({
    this.items = const [],
    this.isLoading = false,
  });

  WishlistState copyWith({
    List<WishlistItem>? items,
    bool? isLoading,
  }) {
    return WishlistState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Wishlist notifier
class WishlistNotifier extends StateNotifier<WishlistState> {
  final Ref ref;

  WishlistNotifier(this.ref) : super(const WishlistState());

  void addToWishlist(Product product) {
    // Check if already in wishlist
    if (state.items.any((item) => item.productId == product.id)) {
      return;
    }

    // Use the unified basePrice from product model
    final price = product.basePrice;

    final newItem = WishlistItem(
      id: const Uuid().v4(),
      productId: product.id,
      productName: product.name,
      productImage: product.primaryImage,
      tier: product.tier.displayName,
      priceAtSave: price,
      currentPrice: price,
      addedAt: DateTime.now(),
    );

    state = state.copyWith(items: [...state.items, newItem]);
  }

  void removeFromWishlist(String productId) {
    state = state.copyWith(
      items: state.items.where((item) => item.productId != productId).toList(),
    );
  }

  void toggleWishlist(Product product) {
    if (isInWishlist(product.id)) {
      removeFromWishlist(product.id);
    } else {
      addToWishlist(product);
    }
  }

  bool isInWishlist(String productId) {
    return state.items.any((item) => item.productId == productId);
  }

  void updatePrices() {
    // Update current prices to match basePrice (since basePrice uses fixed rate)
    final updatedItems = state.items.map((item) {
      return WishlistItem(
        id: item.id,
        productId: item.productId,
        productName: item.productName,
        productImage: item.productImage,
        tier: item.tier,
        priceAtSave: item.priceAtSave,
        currentPrice: item.priceAtSave, // Same as priceAtSave since basePrice is fixed
        addedAt: item.addedAt,
      );
    }).toList();

    state = state.copyWith(items: updatedItems);
  }
}

/// Wishlist provider
final wishlistProvider = StateNotifierProvider<WishlistNotifier, WishlistState>((ref) {
  return WishlistNotifier(ref);
});

/// Wishlist count
final wishlistCountProvider = Provider<int>((ref) {
  return ref.watch(wishlistProvider).items.length;
});

/// Check if product is in wishlist
final isInWishlistProvider = Provider.family<bool, String>((ref, productId) {
  return ref.watch(wishlistProvider).items.any((item) => item.productId == productId);
});

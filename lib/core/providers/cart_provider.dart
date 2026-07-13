import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../data/models/models.dart';
import 'providers.dart';

/// Cart state
class CartState {
  final List<CartItem> items;
  final String? appliedCoupon;
  final double discountPercent;
  final bool isLoading;

  const CartState({
    this.items = const [],
    this.appliedCoupon,
    this.discountPercent = 0,
    this.isLoading = false,
  });

  int get itemCount => items.length;
  double get subtotal => items.fold(0, (sum, item) => sum + item.totalPrice);

  CartState copyWith({
    List<CartItem>? items,
    String? appliedCoupon,
    double? discountPercent,
    bool? isLoading,
  }) {
    return CartState(
      items: items ?? this.items,
      appliedCoupon: appliedCoupon ?? this.appliedCoupon,
      discountPercent: discountPercent ?? this.discountPercent,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

/// Cart notifier
class CartNotifier extends StateNotifier<CartState> {
  final Ref ref;

  CartNotifier(this.ref) : super(const CartState());

  void addToCart(Product product, {String? size, int quantity = 1}) {
    final rates = ref.read(liveRatesProvider);

    // Calculate price snapshot
    double metalValue = product.weightGrams * rates.gold22kPerGram;
    double makingCharge = metalValue * (product.makingChargeValue / 100);
    double priceSnapshot = metalValue + makingCharge + product.stoneCharges;
    double gst = priceSnapshot * 0.03;
    priceSnapshot = priceSnapshot + gst;

    final newItem = CartItem(
      id: const Uuid().v4(),
      productId: product.id,
      productName: product.name,
      productImage: product.primaryImage,
      tier: product.tier.displayName,
      size: size,
      quantity: quantity,
      priceSnapshot: priceSnapshot / quantity, // Per item
      metalWeightSnapshot: product.weightGrams,
      rateSnapshot: rates.gold22kPerGram,
      addedAt: DateTime.now(),
    );

    // Check if same product with same size already in cart
    final existingIndex = state.items.indexWhere(
      (item) => item.productId == product.id && item.size == size,
    );

    if (existingIndex >= 0) {
      final updatedItems = List<CartItem>.from(state.items);
      final existing = updatedItems[existingIndex];
      updatedItems[existingIndex] = existing.copyWith(
        quantity: existing.quantity + quantity,
      );
      state = state.copyWith(items: updatedItems);
    } else {
      state = state.copyWith(items: [...state.items, newItem]);
    }
  }

  void removeFromCart(String itemId) {
    state = state.copyWith(
      items: state.items.where((item) => item.id != itemId).toList(),
    );
  }

  void updateQuantity(String itemId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(itemId);
      return;
    }

    final updatedItems = state.items.map((item) {
      if (item.id == itemId) {
        return item.copyWith(quantity: quantity);
      }
      return item;
    }).toList();

    state = state.copyWith(items: updatedItems);
  }

  void saveForLater(String itemId) {
    // In production, move to a saved items list
    removeFromCart(itemId);
  }

  void applyCoupon(String coupon) {
    // Mock coupon validation
    if (coupon.toUpperCase() == 'WELCOME10') {
      state = state.copyWith(
        appliedCoupon: coupon,
        discountPercent: 10,
      );
    } else if (coupon.toUpperCase() == 'FESTIVE20') {
      state = state.copyWith(
        appliedCoupon: coupon,
        discountPercent: 20,
      );
    }
  }

  void removeCoupon() {
    state = CartState(
      items: state.items,
      appliedCoupon: null,
      discountPercent: 0,
    );
  }

  void clearCart() {
    state = const CartState();
  }
}

/// Cart provider
final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier(ref);
});

/// Cart item count
final cartItemCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).itemCount;
});

/// Cart total with calculations
final cartTotalProvider = Provider<CartTotal>((ref) {
  final cart = ref.watch(cartProvider);
  final subtotal = cart.subtotal;
  final discount = subtotal * (cart.discountPercent / 100);
  final afterDiscount = subtotal - discount;

  // Making charges (approx 20% of subtotal)
  final makingCharges = afterDiscount * 0.20;
  final gst = (afterDiscount + makingCharges) * 0.03;
  final deliveryCharge = afterDiscount > 5000 ? 0.0 : 50.0;

  final grandTotal = afterDiscount + makingCharges + gst + deliveryCharge;

  return CartTotal(
    subtotal: subtotal,
    discount: discount,
    makingCharges: makingCharges,
    gst: gst,
    deliveryCharge: deliveryCharge,
    grandTotal: grandTotal,
  );
});

class CartTotal {
  final double subtotal;
  final double discount;
  final double makingCharges;
  final double gst;
  final double deliveryCharge;
  final double grandTotal;

  CartTotal({
    required this.subtotal,
    required this.discount,
    required this.makingCharges,
    required this.gst,
    required this.deliveryCharge,
    required this.grandTotal,
  });
}

import 'package:equatable/equatable.dart';

/// Live gold/silver rate info
class RateInfo extends Equatable {
  final DateTime date;
  final double gold22kPerGram;
  final double gold24kPerGram;
  final double silverPerGram;
  final String source;
  final DateTime lastUpdated;

  const RateInfo({
    required this.date,
    required this.gold22kPerGram,
    required this.gold24kPerGram,
    required this.silverPerGram,
    required this.source,
    required this.lastUpdated,
  });

  factory RateInfo.empty() {
    return RateInfo(
      date: DateTime.now(),
      gold22kPerGram: 0,
      gold24kPerGram: 0,
      silverPerGram: 0,
      source: 'Unknown',
      lastUpdated: DateTime.now(),
    );
  }

  RateInfo copyWith({
    DateTime? date,
    double? gold22kPerGram,
    double? gold24kPerGram,
    double? silverPerGram,
    String? source,
    DateTime? lastUpdated,
  }) {
    return RateInfo(
      date: date ?? this.date,
      gold22kPerGram: gold22kPerGram ?? this.gold22kPerGram,
      gold24kPerGram: gold24kPerGram ?? this.gold24kPerGram,
      silverPerGram: silverPerGram ?? this.silverPerGram,
      source: source ?? this.source,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  bool get isStale {
    final diff = DateTime.now().difference(lastUpdated);
    return diff.inMinutes > 30;
  }

  @override
  List<Object?> get props => [date, gold22kPerGram, gold24kPerGram, silverPerGram, source, lastUpdated];
}

/// Cart item with price snapshot
class CartItem extends Equatable {
  final String id;
  final String productId;
  final String productName;
  final String productImage;
  final String tier;
  final String? size;
  final int quantity;
  final double priceSnapshot;
  final double metalWeightSnapshot;
  final double rateSnapshot;
  final DateTime addedAt;

  const CartItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.tier,
    this.size,
    required this.quantity,
    required this.priceSnapshot,
    required this.metalWeightSnapshot,
    required this.rateSnapshot,
    required this.addedAt,
  });

  double get totalPrice => priceSnapshot * quantity;

  CartItem copyWith({
    String? id,
    String? productId,
    String? productName,
    String? productImage,
    String? tier,
    String? size,
    int? quantity,
    double? priceSnapshot,
    double? metalWeightSnapshot,
    double? rateSnapshot,
    DateTime? addedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      tier: tier ?? this.tier,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
      priceSnapshot: priceSnapshot ?? this.priceSnapshot,
      metalWeightSnapshot: metalWeightSnapshot ?? this.metalWeightSnapshot,
      rateSnapshot: rateSnapshot ?? this.rateSnapshot,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  List<Object?> get props => [id, productId, productName, productImage, tier, size, quantity, priceSnapshot, metalWeightSnapshot, rateSnapshot, addedAt];
}

/// Wishlist item
class WishlistItem extends Equatable {
  final String id;
  final String productId;
  final String productName;
  final String productImage;
  final String tier;
  final double priceAtSave;
  final double? currentPrice;
  final DateTime addedAt;

  const WishlistItem({
    required this.id,
    required this.productId,
    required this.productName,
    required this.productImage,
    required this.tier,
    required this.priceAtSave,
    this.currentPrice,
    required this.addedAt,
  });

  bool get hasPriceChange => currentPrice != null && currentPrice != priceAtSave;

  WishlistItem copyWith({
    String? id,
    String? productId,
    String? productName,
    String? productImage,
    String? tier,
    double? priceAtSave,
    double? currentPrice,
    DateTime? addedAt,
  }) {
    return WishlistItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productImage: productImage ?? this.productImage,
      tier: tier ?? this.tier,
      priceAtSave: priceAtSave ?? this.priceAtSave,
      currentPrice: currentPrice ?? this.currentPrice,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  List<Object?> get props => [id, productId, productName, productImage, tier, priceAtSave, currentPrice, addedAt];
}

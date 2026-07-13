import 'package:equatable/equatable.dart';
import '../../core/utils/price_calculator.dart';

/// Product tier enum
enum ProductTier { premium, signature, essentials }

extension ProductTierExtension on ProductTier {
  String get displayName {
    switch (this) {
      case ProductTier.premium:
        return 'Premium';
      case ProductTier.signature:
        return 'Signature';
      case ProductTier.essentials:
        return 'Essentials';
    }
  }

  static ProductTier fromString(String value) {
    switch (value.toLowerCase()) {
      case 'premium':
        return ProductTier.premium;
      case 'signature':
        return ProductTier.signature;
      case 'essentials':
        return ProductTier.essentials;
      default:
        return ProductTier.signature;
    }
  }
}

/// Making charge calculation type
enum MakingChargeType { percentage, flat }

/// Product model
class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final List<String> images;
  final String? videoUrl;
  final String category;
  final ProductTier tier;
  final String metalType;
  final int purity;
  final double weightGrams;
  final MakingChargeType makingChargeType;
  final double makingChargeValue;
  final double stoneCharges;
  final List<String> availableSizes;
  final int stock;
  final double rating;
  final int reviewCount;
  final bool isCustomizable;
  final bool isFeatured;
  final List<String> tags;
  final DateTime createdAt;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.images,
    this.videoUrl,
    required this.category,
    required this.tier,
    required this.metalType,
    required this.purity,
    required this.weightGrams,
    required this.makingChargeType,
    required this.makingChargeValue,
    this.stoneCharges = 0,
    this.availableSizes = const [],
    this.stock = 0,
    this.rating = 0,
    this.reviewCount = 0,
    this.isCustomizable = false,
    this.isFeatured = false,
    this.tags = const [],
    required this.createdAt,
  });

  /// Calculate the base price for this product
  /// Uses standard gold rate (5000/gram for 22K) + making charges + stone charges
  double get basePrice {
    const defaultRate = 5000.0; // ₹5000 per gram for 22K gold
    final calc = PriceCalculator.calculatePrice(
      weightGrams: weightGrams,
      metalType: metalType,
      purity: purity,
      makingChargeType: makingChargeType,
      makingChargeValue: makingChargeValue,
      stoneCharges: stoneCharges,
      ratePerGram: defaultRate,
    );
    return calc.subtotal; // Metal value + making charges + stone charges (excludes GST)
  }

  String get primaryImage => images.isNotEmpty ? images.first : '';

  bool get isInStock => stock > 0;

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        images,
        videoUrl,
        category,
        tier,
        metalType,
        purity,
        weightGrams,
        makingChargeType,
        makingChargeValue,
        stoneCharges,
        availableSizes,
        stock,
        rating,
        reviewCount,
        isCustomizable,
        isFeatured,
        tags,
        createdAt,
      ];
}

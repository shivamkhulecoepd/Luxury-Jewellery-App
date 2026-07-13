import '../../data/models/models.dart';

/// Price calculator utility for jewellery business logic
class PriceCalculator {
  PriceCalculator._();

  /// Calculate full price breakdown for a product
  static PriceCalculation calculatePrice({
    required double weightGrams,
    required String metalType,
    required int purity,
    required MakingChargeType makingChargeType,
    required double makingChargeValue,
    double stoneCharges = 0,
    double ratePerGram = 0,
    double gstPercent = 3,
  }) {
    // Calculate metal value
    double metalValue = 0;
    if (ratePerGram > 0 && (metalType.toLowerCase() == 'gold' || metalType.toLowerCase() == 'silver')) {
      // Adjust purity factor for gold
      double purityFactor = metalType.toLowerCase() == 'gold' ? purity / 24 : 1;
      metalValue = weightGrams * ratePerGram * purityFactor;
    }

    // Calculate making charge
    double makingCharge;
    if (makingChargeType == MakingChargeType.percentage) {
      makingCharge = metalValue * (makingChargeValue / 100);
    } else {
      makingCharge = makingChargeValue;
    }

    // Calculate subtotal
    double subtotal = metalValue + makingCharge + stoneCharges;

    // Calculate GST
    double gst = subtotal * (gstPercent / 100);

    // Grand total
    double grandTotal = subtotal + gst;

    return PriceCalculation(
      metalValue: metalValue,
      metalWeight: weightGrams,
      purity: purity,
      ratePerGram: ratePerGram,
      makingCharge: makingCharge,
      makingChargePercent: makingChargeType == MakingChargeType.percentage ? makingChargeValue : null,
      makingChargeFlat: makingChargeType == MakingChargeType.flat ? makingChargeValue : null,
      stoneCharges: stoneCharges,
      subtotal: subtotal,
      gstPercent: gstPercent,
      gst: gst,
      grandTotal: grandTotal,
    );
  }

  /// Calculate price for cart item (uses snapshot rates)
  static double calculateCartItemTotal(CartItem item, double currentRate) {
    double metalValue = item.metalWeightSnapshot * currentRate;
    double makingCharge = metalValue * 0.20; // Assume 20% making charge
    return (metalValue + makingCharge) * item.quantity;
  }

  /// Check if rate has changed significantly since item was added
  static bool hasRateChanged(CartItem item, double currentRate) {
    return (currentRate - item.rateSnapshot).abs() > 10; // >10 Rs change
  }

  /// Get applicable payment methods based on tier and amount
  static List<PaymentMethod> getAvailablePaymentMethods({
    required ProductTier tier,
    required double totalAmount,
    double codThreshold = 5000,
    double emiThreshold = 10000,
  }) {
    List<PaymentMethod> methods = [
      PaymentMethod.upi,
      PaymentMethod.card,
      PaymentMethod.netBanking,
      PaymentMethod.wallet,
    ];

    // COD only for Essentials under threshold
    if (tier == ProductTier.essentials && totalAmount <= codThreshold) {
      methods.add(PaymentMethod.cod);
    }

    // EMI only above threshold
    if (totalAmount >= emiThreshold) {
      methods.add(PaymentMethod.emi);
    }

    return methods;
  }

  /// Calculate loyalty points earned
  static int calculateLoyaltyPoints(double amount) {
    // 1 point per 100 rupees
    return (amount / 100).floor();
  }
}

/// Price calculation result
class PriceCalculation {
  final double metalValue;
  final double metalWeight;
  final int purity;
  final double ratePerGram;
  final double makingCharge;
  final double? makingChargePercent;
  final double? makingChargeFlat;
  final double stoneCharges;
  final double subtotal;
  final double gstPercent;
  final double gst;
  final double grandTotal;

  const PriceCalculation({
    required this.metalValue,
    required this.metalWeight,
    required this.purity,
    required this.ratePerGram,
    required this.makingCharge,
    this.makingChargePercent,
    this.makingChargeFlat,
    required this.stoneCharges,
    required this.subtotal,
    required this.gstPercent,
    required this.gst,
    required this.grandTotal,
  });

  String get formattedTotal {
    if (grandTotal >= 100000) {
      return '₹${(grandTotal / 100000).toStringAsFixed(2)}L';
    } else if (grandTotal >= 1000) {
      return '₹${(grandTotal / 1000).toStringAsFixed(1)}K';
    }
    return '₹${grandTotal.toStringAsFixed(0)}';
  }
}

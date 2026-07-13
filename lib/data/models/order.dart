import 'package:equatable/equatable.dart';
import 'user.dart';

/// Order status enum
enum OrderStatus {
  placed,
  confirmed,
  inMaking,
  qualityCheck,
  dispatched,
  outForDelivery,
  delivered,
  pickupReady,
  cancelled,
  returned,
}

extension OrderStatusExtension on OrderStatus {
  String get displayName {
    switch (this) {
      case OrderStatus.placed:
        return 'Order Placed';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.inMaking:
        return 'In Making';
      case OrderStatus.qualityCheck:
        return 'Quality Check';
      case OrderStatus.dispatched:
        return 'Dispatched';
      case OrderStatus.outForDelivery:
        return 'Out for Delivery';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.pickupReady:
        return 'Ready for Pickup';
      case OrderStatus.cancelled:
        return 'Cancelled';
      case OrderStatus.returned:
        return 'Returned';
    }
  }

  static OrderStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'placed':
        return OrderStatus.placed;
      case 'confirmed':
        return OrderStatus.confirmed;
      case 'inmaking':
      case 'in_making':
        return OrderStatus.inMaking;
      case 'qualitycheck':
      case 'quality_check':
        return OrderStatus.qualityCheck;
      case 'dispatched':
        return OrderStatus.dispatched;
      case 'outfordelivery':
      case 'out_for_delivery':
        return OrderStatus.outForDelivery;
      case 'delivered':
        return OrderStatus.delivered;
      case 'pickupready':
      case 'pickup_ready':
        return OrderStatus.pickupReady;
      case 'cancelled':
        return OrderStatus.cancelled;
      case 'returned':
        return OrderStatus.returned;
      default:
        return OrderStatus.placed;
    }
  }
}

/// Payment method
enum PaymentMethod {
  upi,
  card,
  netBanking,
  wallet,
  cod,
  emi,
}

extension PaymentMethodExtension on PaymentMethod {
  String get displayName {
    switch (this) {
      case PaymentMethod.upi:
        return 'UPI';
      case PaymentMethod.card:
        return 'Credit/Debit Card';
      case PaymentMethod.netBanking:
        return 'Net Banking';
      case PaymentMethod.wallet:
        return 'Wallet';
      case PaymentMethod.cod:
        return 'Cash on Delivery';
      case PaymentMethod.emi:
        return 'EMI';
    }
  }

  static PaymentMethod fromString(String value) {
    switch (value.toLowerCase()) {
      case 'upi':
        return PaymentMethod.upi;
      case 'card':
        return PaymentMethod.card;
      case 'netbanking':
        return PaymentMethod.netBanking;
      case 'wallet':
        return PaymentMethod.wallet;
      case 'cod':
        return PaymentMethod.cod;
      case 'emi':
        return PaymentMethod.emi;
      default:
        return PaymentMethod.upi;
    }
  }
}

/// Order model
class Order extends Equatable {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final Address deliveryAddress;
  final bool isStorePickup;
  final String? pickupStoreName;
  final PaymentMethod paymentMethod;
  final String paymentStatus;
  final OrderStatus orderStatus;
  final PriceBreakdown priceBreakdown;
  final DateTime placedAt;
  final DateTime? expectedDate;
  final String? invoiceUrl;
  final String? trackingNumber;
  final String? customNotes;

  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.deliveryAddress,
    this.isStorePickup = false,
    this.pickupStoreName,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.priceBreakdown,
    required this.placedAt,
    this.expectedDate,
    this.invoiceUrl,
    this.trackingNumber,
    this.customNotes,
  });

  double get totalAmount => priceBreakdown.grandTotal;

  @override
  List<Object?> get props => [id, userId, items, deliveryAddress, isStorePickup, pickupStoreName, paymentMethod, paymentStatus, orderStatus, priceBreakdown, placedAt, expectedDate, invoiceUrl, trackingNumber, customNotes];
}

class OrderItem extends Equatable {
  final String productId;
  final String productName;
  final String productImage;
  final String? size;
  final int quantity;
  final double price;
  final String tier;

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.productImage,
    this.size,
    required this.quantity,
    required this.price,
    required this.tier,
  });

  @override
  List<Object?> get props => [productId, productName, productImage, size, quantity, price, tier];
}

/// Price breakdown for orders
class PriceBreakdown extends Equatable {
  final double subtotal;
  final double makingCharges;
  final double gst;
  final double discount;
  final double deliveryCharge;
  final double insuranceCharge;
  final double grandTotal;

  const PriceBreakdown({
    required this.subtotal,
    required this.makingCharges,
    required this.gst,
    this.discount = 0,
    this.deliveryCharge = 0,
    this.insuranceCharge = 0,
    required this.grandTotal,
  });

  @override
  List<Object?> get props => [subtotal, makingCharges, gst, discount, deliveryCharge, insuranceCharge, grandTotal];
}

/// Store/Branch location
class StoreBranch extends Equatable {
  final String id;
  final String name;
  final String address;
  final String city;
  final String phone;
  final double geoLat;
  final double geoLng;
  final List<String> openingHours;
  final bool isActive;

  const StoreBranch({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.phone,
    required this.geoLat,
    required this.geoLng,
    required this.openingHours,
    this.isActive = true,
  });

  @override
  List<Object?> get props => [id, name, address, city, phone, geoLat, geoLng, openingHours, isActive];
}

/// Appointment model
class Appointment extends Equatable {
  final String id;
  final String userId;
  final StoreBranch branch;
  final DateTime preferredDate;
  final String timeSlot;
  final String occasion;
  final String? tierInterest;
  final String? itemReference;
  final AppointmentStatus status;
  final String? notes;
  final DateTime createdAt;

  const Appointment({
    required this.id,
    required this.userId,
    required this.branch,
    required this.preferredDate,
    required this.timeSlot,
    required this.occasion,
    this.tierInterest,
    this.itemReference,
    required this.status,
    this.notes,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, userId, branch, preferredDate, timeSlot, occasion, tierInterest, itemReference, status, notes, createdAt];
}

enum AppointmentStatus { pending, confirmed, completed, cancelled }

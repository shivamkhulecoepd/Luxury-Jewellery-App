import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../data/models/models.dart';
import '../../../shared_widgets/empty_states.dart';
import '../../../shared_widgets/detail_widgets.dart';

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    // Mock orders
    final orders = _mockOrders;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('My Orders'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: orders.isEmpty
          ? EmptyStateView.orders(onBrowse: () => context.go('/collections'))
          : ListView.builder(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return _OrderCard(order: order);
              },
            ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;

  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;
    
    return GestureDetector(
      onTap: () => context.push('/orders/${order.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${order.id}',
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                _StatusChip(status: order.orderStatus),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Placed on ${_formatDate(order.placedAt)}',
              style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
            ),
            Divider(height: AppSpacing.lg, color: colorScheme.outlineVariant),
            Row(
              children: [
                // Product images
                SizedBox(
                  width: 60,
                  height: 60,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppSpacing.sm),
                        child: Image.network(
                          order.items.first.productImage,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            color: colorScheme.surfaceContainerHighest,
                          ),
                        ),
                      ),
                      if (order.items.length > 1)
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: goldColor,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '+${order.items.length - 1}',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.items.first.productName,
                        style: textTheme.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (order.items.length > 1)
                        Text(
                          '+${order.items.length - 1} more items',
                          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                    ],
                  ),
                ),
                Text(
                  '₹${order.totalAmount.toStringAsFixed(0)}',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _StatusChip extends StatelessWidget {
  final OrderStatus status;

  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    Color statusColor;
    switch (status) {
      case OrderStatus.delivered:
        statusColor = Colors.green;
        break;
      case OrderStatus.cancelled:
      case OrderStatus.returned:
        statusColor = colorScheme.error;
        break;
      default:
        statusColor = colorScheme.primary;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.pill),
      ),
      child: Text(
        status.displayName,
        style: textTheme.labelSmall?.copyWith(
          color: statusColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class OrderDetailScreen extends StatelessWidget {
  final String orderId;

  const OrderDetailScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    // Mock order details
    final order = _mockOrders.first;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: Text('Order #${order.id}'),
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
            // Status
            _StatusCard(status: order.orderStatus),

            const SizedBox(height: AppSpacing.lg),

            // Timeline
            Text('Order Timeline', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSpacing.md),
            OrderStatusTimeline(
              steps: _getTimelineSteps(order),
              currentStep: _getCurrentStep(order.orderStatus),
            ),

            const SizedBox(height: AppSpacing.xl),

            // Items
            Text('Items', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSpacing.md),
            ...(order.items.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.md),
                  border: Border.all(color: colorScheme.outlineVariant),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSpacing.sm),
                      child: Image.network(
                        item.productImage,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          width: 60,
                          height: 60,
                          color: colorScheme.surfaceContainerHighest,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.productName, style: textTheme.titleSmall),
                          if (item.size != null)
                            Text('Size: ${item.size}', style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                          Text('Qty: ${item.quantity}', style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                        ],
                      ),
                    ),
                    Text(
                      '₹${item.price.toStringAsFixed(0)}',
                      style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              );
            })),

            const SizedBox(height: AppSpacing.lg),

            // Delivery address
            Text('Delivery Address', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(AppSpacing.md),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.deliveryAddress.fullName, style: textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(order.deliveryAddress.fullAddress, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                  Text(order.deliveryAddress.phone, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),
          ],
        ),
      ),
    );
  }

  List<OrderStatusStep> _getTimelineSteps(Order order) {
    return [
      OrderStatusStep(
        title: 'Order Placed',
        subtitle: 'Your order has been confirmed',
        date: order.placedAt,
      ),
      OrderStatusStep(
        title: 'Processing',
        subtitle: 'Your order is being prepared',
        date: order.placedAt.add(const Duration(days: 1)),
      ),
      OrderStatusStep(
        title: 'Quality Check',
        subtitle: 'Ensuring the finest quality',
        date: order.placedAt.add(const Duration(days: 2)),
      ),
      OrderStatusStep(
        title: 'Dispatched',
        subtitle: 'Your order is on its way',
        date: order.placedAt.add(const Duration(days: 4)),
      ),
      OrderStatusStep(
        title: 'Delivered',
        subtitle: 'Enjoy your jewellery!',
        date: order.placedAt.add(const Duration(days: 7)),
      ),
    ];
  }

  int _getCurrentStep(OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
        return 0;
      case OrderStatus.confirmed:
        return 1;
      case OrderStatus.inMaking:
      case OrderStatus.qualityCheck:
        return 2;
      case OrderStatus.dispatched:
        return 3;
      case OrderStatus.outForDelivery:
      case OrderStatus.delivered:
        return 4;
      default:
        return 0;
    }
  }
}

class _StatusCard extends StatelessWidget {
  final OrderStatus status;

  const _StatusCard({required this.status});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    
    Color statusColor;
    IconData icon;

    switch (status) {
      case OrderStatus.delivered:
        statusColor = Colors.green;
        icon = Icons.check_circle;
        break;
      case OrderStatus.cancelled:
      case OrderStatus.returned:
        statusColor = colorScheme.error;
        icon = Icons.cancel;
        break;
      default:
        statusColor = colorScheme.primary;
        icon = Icons.local_shipping;
    }

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      ),
      child: Row(
        children: [
          Icon(icon, color: statusColor, size: 40),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  status.displayName,
                  style: textTheme.titleLarge?.copyWith(color: statusColor, fontWeight: FontWeight.bold),
                ),
                Text(
                  _getStatusMessage(status),
                  style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusMessage(OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
        return 'Your order has been received';
      case OrderStatus.confirmed:
        return 'Order confirmed, preparing for dispatch';
      case OrderStatus.inMaking:
        return 'Your jewellery is being crafted';
      case OrderStatus.qualityCheck:
        return 'Final quality inspection in progress';
      case OrderStatus.dispatched:
        return 'Your order has been shipped';
      case OrderStatus.outForDelivery:
        return 'Out for delivery today';
      case OrderStatus.delivered:
        return 'Successfully delivered';
      default:
        return '';
    }
  }
}

// Mock data
final _mockOrders = [
  Order(
    id: 'AUR123456',
    userId: 'user_001',
    items: [
      OrderItem(
        productId: 'p001',
        productName: 'Royal Kundan Bridal Set',
        productImage: 'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=800',
        quantity: 1,
        price: 250000,
        tier: 'Premium',
      ),
      OrderItem(
        productId: 'p003',
        productName: 'Antique Gold Jhumka Earrings',
        productImage: 'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800',
        quantity: 1,
        price: 45000,
        tier: 'Premium',
      ),
    ],
    deliveryAddress: Address(
      id: '1',
      label: 'Home',
      fullName: 'Test User',
      phone: '9876543210',
      line1: '123 Main Street',
      city: 'Mumbai',
      state: 'Maharashtra',
      pincode: '400001',
    ),
    paymentMethod: PaymentMethod.card,
    paymentStatus: 'paid',
    orderStatus: OrderStatus.dispatched,
    priceBreakdown: const PriceBreakdown(
      subtotal: 295000,
      makingCharges: 50000,
      gst: 10350,
      grandTotal: 355350,
    ),
    placedAt: DateTime.now().subtract(const Duration(days: 3)),
  ),
];

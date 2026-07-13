import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/providers/cart_provider.dart';
import '../../../data/models/models.dart';
import '../../../shared_widgets/buttons.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  int _currentStep = 0;
  bool _isStorePickup = false;
  String? _selectedAddressId;
  String? _selectedPaymentMethod;
  final _addressFormKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressLine1Controller = TextEditingController();
  final _addressLine2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _pincodeController = TextEditingController();

  final List<Address> _savedAddresses = [
    Address(
      id: '1',
      label: 'Home',
      fullName: 'Test User',
      phone: '9876543210',
      line1: '123 Main Street',
      line2: 'Apartment 4B',
      city: 'Mumbai',
      state: 'Maharashtra',
      pincode: '400001',
      isDefault: true,
    ),
  ];

  final List<Map<String, dynamic>> _paymentMethods = [
    {'id': 'upi', 'name': 'UPI', 'icon': Icons.qr_code},
    {'id': 'card', 'name': 'Credit/Debit Card', 'icon': Icons.credit_card},
    {'id': 'netbanking', 'name': 'Net Banking', 'icon': Icons.account_balance},
    {'id': 'wallet', 'name': 'Wallet', 'icon': Icons.account_balance_wallet},
    {'id': 'cod', 'name': 'Cash on Delivery', 'icon': Icons.payments_outlined},
    {'id': 'emi', 'name': 'EMI', 'icon': Icons.calendar_month},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressLine1Controller.dispose();
    _addressLine2Controller.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 2) {
      setState(() => _currentStep++);
    } else {
      _placeOrder();
    }
  }

  void _placeOrder() {
    context.push('/payment');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final cart = ref.watch(cartProvider);
    final cartTotal = ref.watch(cartTotalProvider);

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Column(
        children: [
          // Progress indicator
          _CheckoutProgress(currentStep: _currentStep),

          // Step content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              child: Column(
                children: [
                  // Step 1: Address
                  if (_currentStep == 0) _buildAddressStep(),

                  // Step 2: Payment
                  if (_currentStep == 1) _buildPaymentStep(),

                  // Step 3: Review
                  if (_currentStep == 2) _buildReviewStep(cart, cartTotal),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: PrimaryButton(
            text: _currentStep == 2 ? 'Place Order' : 'Continue',
            onPressed: _nextStep,
          ),
        ),
      ),
    );
  }

  Widget _buildAddressStep() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Pickup/Delivery toggle
        Row(
          children: [
            Expanded(
              child: _ToggleOption(
                label: 'Delivery',
                icon: Icons.local_shipping_outlined,
                isSelected: !_isStorePickup,
                onTap: () => setState(() => _isStorePickup = false),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: _ToggleOption(
                label: 'Store Pickup',
                icon: Icons.storefront_outlined,
                isSelected: _isStorePickup,
                onTap: () => setState(() => _isStorePickup = true),
              ),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.xl),

        if (_isStorePickup) ...[
          Text('Select Store', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: AppSpacing.md),
          _StoreCard(
            name: 'AURUM Jewellers - Main Branch',
            address: '456 Jewellery Lane, Mumbai',
            phone: '+91 98765 43210',
            isSelected: true,
            onTap: () {},
          ),
        ] else ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Saved Addresses', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () => _showAddAddressForm(),
                child: Text('+ Add New', style: TextStyle(color: colorScheme.primary)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          ...(_savedAddresses.map((address) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: _AddressCard(
                address: address,
                isSelected: _selectedAddressId == address.id,
                onTap: () => setState(() => _selectedAddressId = address.id),
              ),
            );
          })),
        ],
      ],
    );
  }

  Widget _buildPaymentStep() {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Select Payment Method', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: AppSpacing.md),
        ...(_paymentMethods.map((method) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _PaymentMethodCard(
              name: method['name'],
              icon: method['icon'],
              isSelected: _selectedPaymentMethod == method['id'],
              onTap: () => setState(() => _selectedPaymentMethod = method['id']),
            ),
          );
        })),
      ],
    );
  }

  Widget _buildReviewStep(CartState cart, CartTotal cartTotal) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Review Your Order', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: AppSpacing.lg),

        // Delivery info
        _ReviewSection(
          title: 'Delivery',
          content: _isStorePickup
              ? 'Store Pickup at AURUM Main Branch'
              : 'Home Delivery to Mumbai 400001',
          onEdit: () => setState(() => _currentStep = 0),
        ),

        const SizedBox(height: AppSpacing.md),

        // Payment info
        _ReviewSection(
          title: 'Payment',
          content: _paymentMethods.firstWhere(
            (m) => m['id'] == _selectedPaymentMethod,
            orElse: () => {'name': 'UPI'},
          )['name'],
          onEdit: () => setState(() => _currentStep = 1),
        ),

        const SizedBox(height: AppSpacing.lg),

        // Items
        Text('Items (${cart.itemCount})', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: AppSpacing.md),
        ...(cart.items.take(2).map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSpacing.sm),
                  child: Image.network(
                    item.productImage,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      width: 50,
                      height: 50,
                      color: colorScheme.surfaceContainerHighest,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    '${item.productName} x${item.quantity}',
                    style: textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '₹${item.totalPrice.toStringAsFixed(0)}',
                  style: textTheme.titleMedium,
                ),
              ],
            ),
          );
        })),

        const SizedBox(height: AppSpacing.lg),

        // Total
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: goldColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppSpacing.md),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Grand Total', style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Text(
                '₹${cartTotal.grandTotal.toStringAsFixed(0)}',
                style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showAddAddressForm() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.md),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Form(
                  key: _addressFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Add New Address', style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: AppSpacing.lg),
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(labelText: 'Full Name'),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _phoneController,
                        decoration: const InputDecoration(labelText: 'Phone Number'),
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _addressLine1Controller,
                        decoration: const InputDecoration(labelText: 'Address Line 1'),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      TextFormField(
                        controller: _addressLine2Controller,
                        decoration: const InputDecoration(labelText: 'Address Line 2'),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _cityController,
                              decoration: const InputDecoration(labelText: 'City'),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: TextFormField(
                              controller: _pincodeController,
                              decoration: const InputDecoration(labelText: 'Pincode'),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      PrimaryButton(
                        text: 'Save Address',
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutProgress extends StatelessWidget {
  final int currentStep;

  const _CheckoutProgress({required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        border: Border(bottom: BorderSide(color: colorScheme.outlineVariant)),
      ),
      child: Row(
        children: [
          _ProgressDot(label: 'Address', isActive: currentStep >= 0, isCompleted: currentStep > 0),
          _ProgressLine(isActive: currentStep > 0),
          _ProgressDot(label: 'Payment', isActive: currentStep >= 1, isCompleted: currentStep > 1),
          _ProgressLine(isActive: currentStep > 1),
          _ProgressDot(label: 'Review', isActive: currentStep >= 2, isCompleted: false),
        ],
      ),
    );
  }
}

class _ProgressDot extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool isCompleted;

  const _ProgressDot({required this.label, required this.isActive, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? goldColor : colorScheme.outlineVariant,
          ),
          child: Center(
            child: isCompleted
                ? Icon(Icons.check, size: 14, color: colorScheme.onPrimary)
                : Text(
                    (['1', '2', '3'][['Address', 'Payment', 'Review'].indexOf(label)]),
                    style: TextStyle(
                      color: isActive ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: isActive ? goldColor : colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _ProgressLine extends StatelessWidget {
  final bool isActive;

  const _ProgressLine({required this.isActive});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final goldColor = colorScheme.primary;

    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 20),
        color: isActive ? goldColor : colorScheme.outlineVariant,
      ),
    );
  }
}

class _ToggleOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _ToggleOption({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected ? goldColor.withValues(alpha: 0.1) : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.md),
          border: Border.all(
            color: isSelected ? goldColor : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? goldColor : colorScheme.onSurfaceVariant),
            const SizedBox(height: AppSpacing.xs),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: isSelected ? goldColor : colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressCard extends StatelessWidget {
  final Address address;
  final bool isSelected;
  final VoidCallback onTap;

  const _AddressCard({required this.address, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.md),
          border: Border.all(
            color: isSelected ? goldColor : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: isSelected,
              onChanged: (_) => onTap(),
              activeColor: goldColor,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(address.label, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(address.fullAddress, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreCard extends StatelessWidget {
  final String name;
  final String address;
  final String phone;
  final bool isSelected;
  final VoidCallback onTap;

  const _StoreCard({
    required this.name,
    required this.address,
    required this.phone,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.md),
          border: Border.all(
            color: isSelected ? goldColor : colorScheme.outlineVariant,
          ),
        ),
        child: Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: isSelected,
              onChanged: (_) => onTap(),
              activeColor: goldColor,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(address, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                  Text(phone, style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentMethodCard({
    required this.name,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final goldColor = colorScheme.primary;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected ? goldColor.withValues(alpha: 0.1) : colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(AppSpacing.md),
          border: Border.all(
            color: isSelected ? goldColor : colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: name,
              groupValue: isSelected ? name : '',
              onChanged: (_) => onTap(),
              activeColor: goldColor,
            ),
            Icon(icon, color: isSelected ? goldColor : colorScheme.onSurfaceVariant),
            const SizedBox(width: AppSpacing.md),
            Text(name, style: textTheme.titleSmall),
          ],
        ),
      ),
    );
  }
}

class _ReviewSection extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback onEdit;

  const _ReviewSection({required this.title, required this.content, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.md),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.labelLarge),
                const SizedBox(height: 4),
                Text(content, style: textTheme.bodyMedium),
              ],
            ),
          ),
          TextButton(onPressed: onEdit, child: const Text('Edit')),
        ],
      ),
    );
  }
}

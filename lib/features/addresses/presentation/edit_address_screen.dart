import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared_widgets/snackbar.dart';

class EditAddressScreen extends StatefulWidget {
  final String addressId;

  const EditAddressScreen({super.key, required this.addressId});

  @override
  State<EditAddressScreen> createState() => _EditAddressScreenState();
}

class _EditAddressScreenState extends State<EditAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressLine1Controller = TextEditingController();
  final _addressLine2Controller = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _pincodeController = TextEditingController();
  
  String _addressType = 'home';
  bool _isDefault = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Load existing address data (simulated)
    _loadAddress();
  }

  void _loadAddress() {
    // In real app, fetch from API based on addressId
    _nameController.text = 'Rahul Sharma';
    _phoneController.text = '9876543210';
    _addressLine1Controller.text = '42, Green Valley Apartments';
    _addressLine2Controller.text = 'Near City Mall, Sector 15';
    _cityController.text = 'Mumbai';
    _stateController.text = 'Maharashtra';
    _pincodeController.text = '400001';
    _addressType = 'home';
    _isDefault = true;
  }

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

  void _saveAddress() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      showAppSnackbar(
        context,
        message: 'Address updated successfully',
        type: AppSnackbarType.success,
      );
      context.pop();
    }
  }

  void _deleteAddress() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Address'),
        content: const Text('Are you sure you want to delete this address?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) {
        showAppSnackbar(
          context,
          message: 'Address deleted',
          type: AppSnackbarType.warning,
        );
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        title: const Text('Edit Address'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
        actions: [
          IconButton(
            onPressed: _deleteAddress,
            icon: const Icon(Icons.delete_outline),
            color: Colors.red,
          ),
          TextButton(
            onPressed: _saveAddress,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Address Type Selection
              Text('Address Type', style: textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  _AddressTypeChip(
                    icon: Icons.home,
                    label: 'Home',
                    isSelected: _addressType == 'home',
                    onTap: () => setState(() => _addressType = 'home'),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _AddressTypeChip(
                    icon: Icons.business,
                    label: 'Office',
                    isSelected: _addressType == 'office',
                    onTap: () => setState(() => _addressType = 'office'),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  _AddressTypeChip(
                    icon: Icons.location_on,
                    label: 'Other',
                    isSelected: _addressType == 'other',
                    onTap: () => setState(() => _addressType = 'other'),
                  ),
                ],
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              // Full Name
              _FormField(
                label: 'Full Name',
                controller: _nameController,
                hint: 'Enter your full name',
                prefixIcon: Icons.person,
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Name is required';
                  return null;
                },
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // Phone Number
              _FormField(
                label: 'Phone Number',
                controller: _phoneController,
                hint: '10-digit mobile number',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Phone number is required';
                  if (value!.length != 10) return 'Enter valid 10-digit number';
                  return null;
                },
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // Address Line 1
              _FormField(
                label: 'Address Line 1',
                controller: _addressLine1Controller,
                hint: 'House/Flat No., Building',
                prefixIcon: Icons.location_on,
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Address is required';
                  return null;
                },
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // Address Line 2
              _FormField(
                label: 'Address Line 2 (Optional)',
                controller: _addressLine2Controller,
                hint: 'Street, Landmark',
                prefixIcon: Icons.location_on_outlined,
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // City & State Row
              Row(
                children: [
                  Expanded(
                    child: _FormField(
                      label: 'City',
                      controller: _cityController,
                      hint: 'City',
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'City is required';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: _FormField(
                      label: 'State',
                      controller: _stateController,
                      hint: 'State',
                      validator: (value) {
                        if (value?.isEmpty ?? true) return 'State is required';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // Pincode
              _FormField(
                label: 'Pincode',
                controller: _pincodeController,
                hint: '6-digit pincode',
                prefixIcon: Icons.pin_drop,
                keyboardType: TextInputType.number,
                maxLength: 6,
                validator: (value) {
                  if (value?.isEmpty ?? true) return 'Pincode is required';
                  if (value!.length != 6) return 'Enter valid 6-digit pincode';
                  return null;
                },
              ),
              
              const SizedBox(height: AppSpacing.lg),
              
              // Default Address Toggle
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                ),
                child: Row(
                  children: [
                    Icon(Icons.star, color: colorScheme.primary),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Set as Default Address', style: textTheme.titleSmall),
                          Text(
                            'This address will be selected by default for deliveries',
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _isDefault,
                      onChanged: (value) => setState(() => _isDefault = value),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              // Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: _isLoading ? null : _saveAddress,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Update Address'),
                ),
              ),
              
              const SizedBox(height: AppSpacing.md),
              
              // Delete Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: _deleteAddress,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                  ),
                  child: const Text('Delete Address'),
                ),
              ),
              
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}

class _AddressTypeChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _AddressTypeChip({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primaryContainer : colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
          border: Border.all(
            color: isSelected ? colorScheme.primary : colorScheme.outline,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.xs),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final int? maxLength;
  final String? Function(String?)? validator;

  const _FormField({
    required this.label,
    required this.controller,
    required this.hint,
    this.prefixIcon,
    this.keyboardType,
    this.maxLength,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLength: maxLength,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
            counterText: '',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              borderSide: BorderSide(color: colorScheme.outline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
              borderSide: BorderSide(color: colorScheme.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

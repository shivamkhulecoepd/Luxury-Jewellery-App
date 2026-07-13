import 'package:flutter/material.dart';
import '../core/theme/app_spacing.dart';

/// Price breakdown card showing detailed pricing
class PriceBreakdownCard extends StatefulWidget {
  final double metalWeight;
  final String metalType;
  final int purity;
  final double ratePerGram;
  final double makingChargePercent;
  final double stoneCharges;
  final double gstPercent;

  const PriceBreakdownCard({
    super.key,
    required this.metalWeight,
    required this.metalType,
    required this.purity,
    required this.ratePerGram,
    required this.makingChargePercent,
    this.stoneCharges = 0,
    this.gstPercent = 3,
  });

  @override
  State<PriceBreakdownCard> createState() => _PriceBreakdownCardState();
}

class _PriceBreakdownCardState extends State<PriceBreakdownCard> {
  bool _isExpanded = false;

  double get metalValue => widget.metalWeight * widget.ratePerGram;
  double get makingCharge => metalValue * (widget.makingChargePercent / 100);
  double get subtotal => metalValue + makingCharge + widget.stoneCharges;
  double get gst => subtotal * (widget.gstPercent / 100);
  double get total => subtotal + gst;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          // Header
          InkWell(
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Icon(
                    Icons.receipt_outlined,
                    size: 20,
                    color: colorScheme.primary,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      'Price breakdown',
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    '₹${_formatPrice(total)}',
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Expanded content
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: _buildBreakdown(),
            crossFadeState: _isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdown() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        0,
        AppSpacing.md,
        AppSpacing.md,
      ),
      child: Column(
        children: [
          Divider(color: colorScheme.outlineVariant),
          const SizedBox(height: AppSpacing.sm),
          _PriceRow(
            label: '${widget.metalType} ${widget.purity}K',
            sublabel: '${widget.metalWeight}g × ₹${widget.ratePerGram.toStringAsFixed(0)}/g',
            value: metalValue,
          ),
          const SizedBox(height: AppSpacing.sm),
          _PriceRow(
            label: 'Making charges',
            sublabel: '${widget.makingChargePercent}% of metal value',
            value: makingCharge,
          ),
          if (widget.stoneCharges > 0) ...[
            const SizedBox(height: AppSpacing.sm),
            _PriceRow(
              label: 'Stone/Design charges',
              value: widget.stoneCharges,
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          _PriceRow(
            label: 'GST',
            sublabel: '@${widget.gstPercent}%',
            value: gst,
            isLast: true,
          ),
          const SizedBox(height: AppSpacing.sm),
          Divider(color: colorScheme.outlineVariant),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '₹${_formatPrice(total)}',
                style: textTheme.titleMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '* Price as per today\'s rate • Final price may vary slightly',
            style: textTheme.bodySmall?.copyWith(
              fontStyle: FontStyle.italic,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _formatPrice(double value) {
    if (value >= 100000) {
      return '${(value / 100000).toStringAsFixed(2)}L';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    }
    return value.toStringAsFixed(0);
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String? sublabel;
  final double value;
  final bool isLast;

  const _PriceRow({
    required this.label,
    this.sublabel,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: textTheme.bodySmall),
              if (sublabel != null)
                Text(
                  sublabel!,
                  style: textTheme.labelSmall?.copyWith(fontSize: 10, color: colorScheme.onSurfaceVariant),
                ),
            ],
          ),
        ),
        Text(
          '₹${_formatPrice(value)}',
          style: textTheme.bodyMedium,
        ),
      ],
    );
  }

  String _formatPrice(double value) {
    if (value >= 100000) {
      return '${(value / 100000).toStringAsFixed(2)}L';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(1)}K';
    }
    return value.toStringAsFixed(0);
  }
}

/// Size guide modal
class SizeGuideModal extends StatelessWidget {
  final String type; // 'ring' or 'bangle'

  const SizeGuideModal({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: AppSpacing.sm),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type == 'ring' ? 'Ring Size Guide' : 'Bangle Size Guide',
                    style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _buildInstructions(context),
                  const SizedBox(height: AppSpacing.lg),
                  _buildSizeTable(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructions(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: colorScheme.primary, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'How to measure',
                style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          if (type == 'ring')
            Text(
              '1. Wrap a string or paper around your finger\n'
              '2. Mark where it overlaps\n'
              '3. Measure the length in mm\n'
              '4. Compare with the chart below',
              style: textTheme.bodySmall,
            )
          else
            Text(
              '1. Measure the diameter of a bangle that fits you\n'
              '2. Or wrap a string around your hand (excluding thumb)\n'
              '3. Compare with the chart below',
              style: textTheme.bodySmall,
            ),
        ],
      ),
    );
  }

  Widget _buildSizeTable(BuildContext context) {
    final data = type == 'ring' ? _ringSizes : _bangleSizes;

    return Table(
      border: TableBorder.all(color: Theme.of(context).colorScheme.outlineVariant),
      columnWidths: const {
        0: FlexColumnWidth(1),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1.5),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer,
          ),
          children: [
            _TableCell('India', isHeader: true),
            _TableCell('US', isHeader: true),
            _TableCell('Diameter (mm)', isHeader: true),
          ],
        ),
        ...data.map((row) => TableRow(
              children: [
                _TableCell(row[0]),
                _TableCell(row[1]),
                _TableCell(row[2]),
              ],
            )),
      ],
    );
  }

  static const _ringSizes = [
    ['5', '4.5', '15.3'],
    ['6', '5', '16.1'],
    ['7', '5.5', '16.9'],
    ['8', '6', '17.7'],
    ['9', '6.5', '18.5'],
    ['10', '7', '19.4'],
    ['11', '7.5', '20.2'],
    ['12', '8', '21.0'],
    ['13', '8.5', '21.8'],
    ['14', '9', '22.6'],
  ];

  static const _bangleSizes = [
    ['2.2', '2-4', '56'],
    ['2.4', '4-6', '60'],
    ['2.6', '6-8', '64'],
    ['2.8', '8-10', '66'],
    ['2.10', '10-12', '70'],
  ];
}

class _TableCell extends StatelessWidget {
  final String text;
  final bool isHeader;

  const _TableCell(this.text, {this.isHeader = false});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Text(
        text,
        style: isHeader
            ? textTheme.labelMedium?.copyWith(color: colorScheme.onPrimaryContainer)
            : textTheme.bodySmall,
        textAlign: TextAlign.center,
      ),
    );
  }
}

/// Order status timeline
class OrderStatusTimeline extends StatelessWidget {
  final List<OrderStatusStep> steps;
  final int currentStep;

  const OrderStatusTimeline({
    super.key,
    required this.steps,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isCompleted = index < currentStep;
        final isCurrent = index == currentStep;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Timeline indicator
            Column(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: isCompleted || isCurrent
                        ? colorScheme.primary
                        : colorScheme.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isCompleted
                        ? Icon(Icons.check, size: 14, color: colorScheme.onPrimary)
                        : isCurrent
                            ? Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: colorScheme.onPrimary,
                                  shape: BoxShape.circle,
                                ),
                              )
                            : null,
                  ),
                ),
                if (index < steps.length - 1)
                  Container(
                    width: 2,
                    height: 32,
                    color: isCompleted ? colorScheme.primary : colorScheme.surfaceContainerHighest,
                  ),
              ],
            ),
            const SizedBox(width: AppSpacing.md),
            // Step content
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: index < steps.length - 1 ? AppSpacing.md : 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      step.title,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
                        color: isCompleted || isCurrent
                            ? colorScheme.onSurface
                            : colorScheme.onSurfaceVariant,
                      ),
                    ),
                    if (step.subtitle != null)
                      Text(
                        step.subtitle!,
                        style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    if (step.date != null)
                      Text(
                        _formatDate(step.date!),
                        style: textTheme.labelSmall?.copyWith(fontSize: 10, color: colorScheme.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} at ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class OrderStatusStep {
  final String title;
  final String? subtitle;
  final DateTime? date;

  OrderStatusStep({required this.title, this.subtitle, this.date});
}

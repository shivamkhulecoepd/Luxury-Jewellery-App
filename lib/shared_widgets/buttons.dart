import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';

/// Primary button with gold gradient fill
class PrimaryButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;
  final double? width;
  final double height;
  final IconData? leadingIcon;

  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.fullWidth = true,
    this.width,
    this.height = AppSpacing.buttonHeight,
    this.leadingIcon,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDisabled = widget.onPressed == null || widget.isLoading;

    return GestureDetector(
      onTapDown: isDisabled ? null : (_) => setState(() => _isPressed = true),
      onTapUp: isDisabled ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: isDisabled ? null : () => setState(() => _isPressed = false),
      onTap: isDisabled
          ? null
          : () {
              HapticFeedback.lightImpact();
              widget.onPressed?.call();
            },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: widget.fullWidth ? double.infinity : widget.width,
        height: widget.height,
        transform: Matrix4.identity()..scale(_isPressed ? 0.97 : 1.0),
        transformAlignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: isDisabled
              ? LinearGradient(
                  colors: [
                    colorScheme.onSurface.withValues(alpha: 0.3),
                    colorScheme.onSurface.withValues(alpha: 0.3),
                  ],
                )
              : AppColors.goldGradient,
          borderRadius: BorderRadius.circular(AppSpacing.buttonRadius),
        ),
        child: Center(
          child: widget.isLoading
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.leadingIcon != null) ...[
                      Icon(widget.leadingIcon, color: Colors.white, size: 20),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                    Text(
                      widget.text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

/// Secondary button with gold outline
class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool fullWidth;
  final double height;
  final IconData? trailingIcon;

  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.fullWidth = true,
    this.height = AppSpacing.buttonHeight,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: Size(fullWidth ? double.infinity : 0, height),
        side: BorderSide(
          color: onPressed == null
              ? colorScheme.onSurface.withValues(alpha: 0.3)
              : colorScheme.primary,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(text, style: textTheme.labelLarge?.copyWith(color: colorScheme.primary)),
          if (trailingIcon != null) ...[
            const SizedBox(width: AppSpacing.sm),
            Icon(trailingIcon, size: 18, color: colorScheme.primary),
          ],
        ],
      ),
    );
  }
}

/// Secondary button with gold outline
class SecondaryIconButton extends StatelessWidget {
  final String text;
  final String? iconPath; // Path to the icon asset
  final IconData? leadingIcon; // Optional leading icon
  final VoidCallback? onPressed;
  final bool fullWidth;
  final double height;
  final IconData? trailingIcon;

  const SecondaryIconButton({
    super.key,
    required this.text,
    this.iconPath,
    this.leadingIcon,
    this.onPressed,
    this.fullWidth = true,
    this.height = AppSpacing.buttonHeight,
    this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          side: BorderSide(
            color: onPressed == null
                ? colorScheme.onSurface.withValues(alpha: 0.3)
                : colorScheme.primary,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconPath != null || leadingIcon != null) ...[
              if (iconPath != null)
                Image.asset(iconPath!, width: 20, height: 20)
              else if (leadingIcon != null)
                Icon(leadingIcon, size: 24, color: colorScheme.onSurface),
              const SizedBox(width: AppSpacing.sm),
            ],
            Text(text, style: textTheme.labelLarge?.copyWith(color: colorScheme.primary)),
            if (trailingIcon != null) ...[
              const SizedBox(width: AppSpacing.sm),
              Icon(trailingIcon, size: 18, color: colorScheme.primary),
            ],
          ],
        ),
      ),
    );
  }
}

/// Text button with gold accent
class GoldTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;

  const GoldTextButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: textTheme.labelLarge?.copyWith(color: colorScheme.primary)),
          if (icon != null) ...[
            const SizedBox(width: AppSpacing.xs),
            Icon(icon, size: 16, color: colorScheme.primary),
          ],
        ],
      ),
    );
  }
}

/// Icon button with gold tint on press
class GoldIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final Color? color;

  const GoldIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = 24,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, size: size),
      color: color ?? colorScheme.onSurface,
      splashColor: colorScheme.primary.withValues(alpha: 0.2),
    );
  }
}

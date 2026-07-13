import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';

/// Snackbar type enum for semantic styling
enum AppSnackbarType {
  success,
  error,
  warning,
  info,
  action,
}

/// Shows a custom-styled snackbar with the appropriate icon and color for the type.
///
/// - [type]: The semantic type (success, error, warning, info, action).
/// - [message]: The text to display.
/// - [actionLabel]: Optional CTA button label.
/// - [action]: Callback when the action button is tapped.
/// - [duration]: How long to show the snackbar. Defaults to 3 seconds.
/// - [dismissOnAction]: Whether tapping action auto-dismisses the snackbar. Defaults to true.
void showAppSnackbar(
  BuildContext context, {
  required String message,
  AppSnackbarType type = AppSnackbarType.info,
  String? actionLabel,
  VoidCallback? action,
  Duration duration = const Duration(seconds: 3),
  bool dismissOnAction = true,
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final isDark = Theme.of(context).brightness == Brightness.dark;

  // Capture the messenger state before the widget tree becomes unstable
  // (navigation / pop inside action callback deactivates the original context)
  final messenger = ScaffoldMessenger.of(context);
  messenger.hideCurrentSnackBar();

  // Resolve colors per type
  final (icon, accentColor, surfaceColor, textColor) = switch (type) {
    AppSnackbarType.success => (
        Icons.check_circle_rounded,
        isDark ? AppColors.successDark : AppColors.success,
        isDark ? AppColors.successDark.withValues(alpha: 0.2) : AppColors.successLight,
        isDark ? Colors.white : AppColors.successDark,
      ),
    AppSnackbarType.error => (
        Icons.error_outline_rounded,
        isDark ? AppColors.errorDark : AppColors.error,
        isDark ? AppColors.errorDark.withValues(alpha: 0.2) : AppColors.errorLight,
        isDark ? Colors.white : AppColors.errorDark,
      ),
    AppSnackbarType.warning => (
        Icons.warning_amber_rounded,
        isDark ? AppColors.warningDark : AppColors.warning,
        isDark ? AppColors.warningDark.withValues(alpha: 0.2) : AppColors.warningLight,
        isDark ? Colors.white : AppColors.warningDark,
      ),
    AppSnackbarType.info => (
        Icons.info_outline_rounded,
        isDark ? AppColors.infoDark : AppColors.info,
        isDark ? AppColors.infoDark.withValues(alpha: 0.2) : AppColors.infoLight,
        isDark ? Colors.white : AppColors.infoDark,
      ),
    AppSnackbarType.action => (
        Icons.notifications_outlined,
        colorScheme.primary,
        colorScheme.primaryContainer.withValues(alpha: 0.3),
        colorScheme.onSurface,
      ),
  };

  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          // Accent icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 18,
              color: accentColor,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          // Message
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      backgroundColor: isDark
          ? AppColors.darkSurfaceVariant
          : AppColors.lightTextPrimary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
      ),
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
        vertical: AppSpacing.md,
      ),
      action: actionLabel != null
          ? SnackBarAction(
              label: actionLabel,
              textColor: isDark ? AppColors.goldEnd : AppColors.goldStart,
              onPressed: () {
                if (dismissOnAction) {
                  messenger.hideCurrentSnackBar();
                }
                action?.call();
                HapticFeedback.lightImpact();
              },
            )
          : null,
      duration: duration,
    ),
  );
}

/// A compact, icon-led inline notification banner widget (non-SnackBar).
/// Use for in-page status messages that should auto-dismiss or be dismissible.
class AppBanner extends StatelessWidget {
  final String message;
  final AppSnackbarType type;
  final VoidCallback? onDismiss;
  final VoidCallback? onActionTap;
  final String? actionLabel;

  const AppBanner({
    super.key,
    required this.message,
    this.type = AppSnackbarType.info,
    this.onDismiss,
    this.onActionTap,
    this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final (icon, accentColor, bgColor, textColor) = switch (type) {
      AppSnackbarType.success => (
          Icons.check_circle_rounded,
          isDark ? AppColors.successDark : AppColors.success,
          isDark ? AppColors.successDark.withValues(alpha: 0.15) : AppColors.successLight,
          isDark ? Colors.white : AppColors.successDark,
        ),
      AppSnackbarType.error => (
          Icons.error_outline_rounded,
          isDark ? AppColors.errorDark : AppColors.error,
          isDark ? AppColors.errorDark.withValues(alpha: 0.15) : AppColors.errorLight,
          isDark ? Colors.white : AppColors.errorDark,
        ),
      AppSnackbarType.warning => (
          Icons.warning_amber_rounded,
          isDark ? AppColors.warningDark : AppColors.warning,
          isDark ? AppColors.warningDark.withValues(alpha: 0.15) : AppColors.warningLight,
          isDark ? Colors.white : AppColors.warningDark,
        ),
      AppSnackbarType.info => (
          Icons.info_outline_rounded,
          isDark ? AppColors.infoDark : AppColors.info,
          isDark ? AppColors.infoDark.withValues(alpha: 0.15) : AppColors.infoLight,
          isDark ? Colors.white : AppColors.infoDark,
        ),
      AppSnackbarType.action => (
          Icons.notifications_outlined,
          colorScheme.primary,
          colorScheme.primaryContainer.withValues(alpha: 0.3),
          colorScheme.onSurface,
        ),
    };

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppSpacing.screenHorizontal,
        vertical: AppSpacing.sm,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.sm),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: accentColor),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (actionLabel != null && onActionTap != null) ...[
            GestureDetector(
              onTap: onActionTap,
              child: Text(
                actionLabel!,
                style: TextStyle(
                  color: accentColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
          if (onDismiss != null) ...[
            const SizedBox(width: AppSpacing.xs),
            GestureDetector(
              onTap: onDismiss,
              child: Icon(
                Icons.close,
                size: 16,
                color: textColor.withValues(alpha: 0.6),
              ),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 250.ms);
  }
}

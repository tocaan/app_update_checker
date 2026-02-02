import 'package:flutter/material.dart';

import '../models/dialog_config.dart';
import '../models/update_config.dart';
import '../services/store_launcher.dart';

class UpdateDialog extends StatelessWidget {
  final bool isRequired;

  final UpdateConfig config;

  final UpdateDialogConfig? dialogConfig;

  const UpdateDialog({
    super.key,
    required this.isRequired,
    required this.config,
    this.dialogConfig,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cfg = dialogConfig ?? const UpdateDialogConfig();

    // Default values
    final title = cfg.title ?? (isRequired ? 'Update Required' : 'Update Available');
    final message = cfg.message ??
        (isRequired
            ? 'A new version of the app is available. Please update to continue using the app.'
            : 'A new version of the app is available. Would you like to update now?');
    final updateButtonText = cfg.updateButtonText ?? 'Update Now';
    final laterButtonText = cfg.laterButtonText ?? 'Later';
    final backgroundColor = cfg.backgroundColor ?? theme.dialogTheme.backgroundColor ?? Colors.white;
    final updateButtonColor = cfg.updateButtonColor ?? theme.primaryColor;
    final updateButtonTextColor = cfg.updateButtonTextColor ?? Colors.white;
    final laterButtonColor = cfg.laterButtonColor ?? Colors.grey[300];
    final laterButtonTextColor = cfg.laterButtonTextColor ?? Colors.black87;
    final titleColor = cfg.titleColor ?? theme.textTheme.titleLarge?.color;
    final messageColor = cfg.messageColor ?? theme.textTheme.bodyMedium?.color;
    final borderRadius = cfg.borderRadius ?? 16.0;
    final contentPadding = cfg.contentPadding ?? const EdgeInsets.all(24.0);
    final buttonBorderRadius = cfg.buttonBorderRadius ?? 8.0;
    final buttonHeight = cfg.buttonHeight ?? 48.0;

    final titleStyle = cfg.titleStyle ??
        TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: titleColor,
        );

    final messageStyle = cfg.messageStyle ??
        TextStyle(
          fontSize: 16,
          color: messageColor,
        );

    return PopScope(
      canPop: !isRequired && (cfg.barrierDismissible),
      child: Dialog(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Padding(
          padding: contentPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon
              if (cfg.icon != null) ...[
                cfg.icon!,
                const SizedBox(height: 16),
              ],

              Text(
                title,
                style: titleStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              Text(
                message,
                style: messageStyle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: buttonHeight,
                child: ElevatedButton(
                  onPressed: cfg.onUpdatePressed ?? () => _onUpdatePressed(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: updateButtonColor,
                    foregroundColor: updateButtonTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(buttonBorderRadius),
                    ),
                  ),
                  child: Text(
                    updateButtonText,
                    style: cfg.buttonTextStyle?.copyWith(color: updateButtonTextColor) ??
                        TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: updateButtonTextColor,
                        ),
                  ),
                ),
              ),
              if (!isRequired) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: buttonHeight,
                  child: TextButton(
                    onPressed: cfg.onLaterPressed ?? () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      backgroundColor: laterButtonColor,
                      foregroundColor: laterButtonTextColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(buttonBorderRadius),
                      ),
                    ),
                    child: Text(
                      laterButtonText,
                      style: cfg.buttonTextStyle?.copyWith(color: laterButtonTextColor) ??
                          TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: laterButtonTextColor,
                          ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _onUpdatePressed(BuildContext context) {
    StoreLauncher.openStore(config);
  }

  static Future<void> show(
    BuildContext context, {
    required bool isRequired,
    required UpdateConfig config,
    UpdateDialogConfig? dialogConfig,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: !isRequired && (dialogConfig?.barrierDismissible ?? true),
      builder: (context) => UpdateDialog(
        isRequired: isRequired,
        config: config,
        dialogConfig: dialogConfig,
      ),
    );
  }
}

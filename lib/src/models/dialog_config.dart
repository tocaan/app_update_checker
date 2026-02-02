import 'package:flutter/material.dart';

class UpdateDialogConfig {
  final String? title;

  final String? message;

  final String? updateButtonText;

  final String? laterButtonText;

  final Color? backgroundColor;

  final Color? updateButtonColor;

  final Color? updateButtonTextColor;

  final Color? laterButtonColor;

  final Color? laterButtonTextColor;

  final Color? titleColor;

  final Color? messageColor;

  final double? borderRadius;

  final EdgeInsets? contentPadding;

  final Widget? icon;

  final TextStyle? titleStyle;

  final TextStyle? messageStyle;

  final TextStyle? buttonTextStyle;

  final double? buttonBorderRadius;

  final double? buttonHeight;

  final VoidCallback? onUpdatePressed;

  final VoidCallback? onLaterPressed;

  final bool barrierDismissible;

  const UpdateDialogConfig({
    this.title,
    this.message,
    this.updateButtonText,
    this.laterButtonText,
    this.backgroundColor,
    this.updateButtonColor,
    this.updateButtonTextColor,
    this.laterButtonColor,
    this.laterButtonTextColor,
    this.titleColor,
    this.messageColor,
    this.borderRadius,
    this.contentPadding,
    this.icon,
    this.titleStyle,
    this.messageStyle,
    this.buttonTextStyle,
    this.buttonBorderRadius,
    this.buttonHeight,
    this.onUpdatePressed,
    this.onLaterPressed,
    this.barrierDismissible = true,
  });

  UpdateDialogConfig copyWith({
    String? title,
    String? message,
    String? updateButtonText,
    String? laterButtonText,
    Color? backgroundColor,
    Color? updateButtonColor,
    Color? updateButtonTextColor,
    Color? laterButtonColor,
    Color? laterButtonTextColor,
    Color? titleColor,
    Color? messageColor,
    double? borderRadius,
    EdgeInsets? contentPadding,
    Widget? icon,
    TextStyle? titleStyle,
    TextStyle? messageStyle,
    TextStyle? buttonTextStyle,
    double? buttonBorderRadius,
    double? buttonHeight,
    VoidCallback? onUpdatePressed,
    VoidCallback? onLaterPressed,
    bool? barrierDismissible,
  }) {
    return UpdateDialogConfig(
      title: title ?? this.title,
      message: message ?? this.message,
      updateButtonText: updateButtonText ?? this.updateButtonText,
      laterButtonText: laterButtonText ?? this.laterButtonText,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      updateButtonColor: updateButtonColor ?? this.updateButtonColor,
      updateButtonTextColor: updateButtonTextColor ?? this.updateButtonTextColor,
      laterButtonColor: laterButtonColor ?? this.laterButtonColor,
      laterButtonTextColor: laterButtonTextColor ?? this.laterButtonTextColor,
      titleColor: titleColor ?? this.titleColor,
      messageColor: messageColor ?? this.messageColor,
      borderRadius: borderRadius ?? this.borderRadius,
      contentPadding: contentPadding ?? this.contentPadding,
      icon: icon ?? this.icon,
      titleStyle: titleStyle ?? this.titleStyle,
      messageStyle: messageStyle ?? this.messageStyle,
      buttonTextStyle: buttonTextStyle ?? this.buttonTextStyle,
      buttonBorderRadius: buttonBorderRadius ?? this.buttonBorderRadius,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      onUpdatePressed: onUpdatePressed ?? this.onUpdatePressed,
      onLaterPressed: onLaterPressed ?? this.onLaterPressed,
      barrierDismissible: barrierDismissible ?? this.barrierDismissible,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:skelter/widgets/app_button/app_button_color.dart';
import 'package:skelter/widgets/app_button/enums/app_button_state_enum.dart';
import 'package:skelter/widgets/app_button/enums/app_button_style_enum.dart';

extension AppButtonDecorationExtension on AppButtonStyle {
  BoxDecoration? toBoxDecoration(
    BuildContext context,
    AppButtonState buttonState, {
    Color? bgColorOverride,
    Color? borderColorOverride,
    double? borderRadiusOverride,
  }) {
    final radius = BorderRadius.circular(borderRadiusOverride ?? 12.0);

    switch (this) {
      case .primary:
        final backgroundColor =
            bgColorOverride ??
            AppButtonColor.resolvePrimaryBg(context, buttonState);
        return BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: backgroundColor),
          borderRadius: radius,
        );

      case .secondary:
        final backgroundColor =
            bgColorOverride ??
            AppButtonColor.resolveSecondaryBg(context, buttonState);
        return BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: backgroundColor),
          borderRadius: radius,
        );

      case .outline:
        return BoxDecoration(
          color:
              bgColorOverride ??
              AppButtonColor.resolveOutlineBg(context, buttonState),
          border: Border.all(
            color:
                borderColorOverride ??
                AppButtonColor.resolveOutlineBorder(context, buttonState),
          ),
          borderRadius: radius,
        );

      case .link:
      case .textOrIcon:
        return null;
    }
  }
}

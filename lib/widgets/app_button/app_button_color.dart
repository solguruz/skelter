import 'package:flutter/material.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/enums/app_button_state_enum.dart';

class AppButtonColor {
  static Color resolvePrimaryBg(BuildContext context, AppButtonState state) {
    final theme = context.currentTheme;
    switch (state) {
      case .normal:
        return theme.bgBrandDefault;
      case .hovered:
        return theme.bgBrandHover;
      case .focused:
        return theme.bgBrandPressed;
      case .disabled:
        return theme.bgNeutralDisabled;
    }
  }

  static Color resolveSecondaryBg(BuildContext context, AppButtonState state) {
    final theme = context.currentTheme;
    switch (state) {
      case .normal:
        return theme.bgBrandLight50;
      case .hovered:
        return theme.bgBrandLight100;
      case .focused:
        return theme.bgBrandLight200;
      case .disabled:
        return theme.bgNeutralDisabled;
    }
  }

  static Color resolveOutlineBorder(
    BuildContext context,
    AppButtonState state,
  ) {
    final theme = context.currentTheme;
    switch (state) {
      case .normal:
        return theme.strokeNeutralLight200;
      case .hovered:
        return theme.strokeNeutralLight200;
      case .focused:
        return theme.strokeNeutralDisabled;
      case .disabled:
        return Colors.transparent;
    }
  }

  static Color resolveOutlineBg(BuildContext context, AppButtonState state) {
    final theme = context.currentTheme;
    switch (state) {
      case .normal:
        return theme.bgShadesWhite;
      case .hovered:
        return theme.bgShadesWhite;
      case .focused:
        return theme.bgShadesWhite;
      case .disabled:
        return theme.bgNeutralDisabled;
    }
  }
}

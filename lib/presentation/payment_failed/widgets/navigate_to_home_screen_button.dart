import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:skelter/i18n/localization.dart';
import 'package:skelter/routes.gr.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class NavigateToHomeScreenButton extends StatelessWidget {
  const NavigateToHomeScreenButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: context.localization.go_to_home,
      style: .textOrIcon,
      foregroundColor: context.currentTheme.textBrandSecondary,
      shouldSetFullWidth: true,
      size: .extraLarge,
      onPressed: () => context.router.pushAndPopUntil(
        const HomeRoute(),
        predicate: (_) => false,
      ),
    );
  }
}

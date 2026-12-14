import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class SubscriptionCloseIcon extends StatelessWidget {
  const SubscriptionCloseIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .centerRight,
      child: AppButton(
        style: .textOrIcon,
        isIconButton: true,
        foregroundColor: context.currentTheme.iconNeutralPressed,
        iconData: TablerIcons.x,
        size: .extraLarge,
        onPressed: () => context.pop(),
      ),
    );
  }
}

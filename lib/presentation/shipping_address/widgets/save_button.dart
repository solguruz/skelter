import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:skelter/i18n/localization.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class SaveAddressButton extends StatelessWidget {
  const SaveAddressButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: context.localization.save,
      shouldSetFullWidth: true,
      size: .extraLarge,
      onPressed: () {
        context.maybePop();
      },
    );
  }
}

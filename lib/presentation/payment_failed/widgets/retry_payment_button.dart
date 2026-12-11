import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skelter/i18n/localization.dart';
import 'package:skelter/presentation/subscription/bloc/subscription_bloc.dart';
import 'package:skelter/presentation/subscription/bloc/subscription_event.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class RetryPaymentButton extends StatelessWidget {
  const RetryPaymentButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: context.localization.retry_payment,
      shouldSetFullWidth: true,
      backgroundColor: context.currentTheme.bgBrandDefault,
      foregroundColor: context.currentTheme.textNeutralLight,
      size: .extraLarge,
      onPressed: () => context.read<SubscriptionBloc>().add(
        const FetchSubscriptionPackagesEvent(),
      ),
    );
  }
}

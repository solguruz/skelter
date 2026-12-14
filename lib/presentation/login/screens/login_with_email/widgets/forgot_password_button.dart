import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skelter/i18n/localization.dart';
import 'package:skelter/presentation/login/bloc/login_bloc.dart';
import 'package:skelter/presentation/login/bloc/login_events.dart';
import 'package:skelter/routes.gr.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      label: context.localization.ask_forgot_password,
      style: .textOrIcon,
      size: .large,
      state: .disabled,
      foregroundColor: context.currentTheme.textNeutralDisable,
      onPressed: () {
        FocusManager.instance.primaryFocus?.unfocus();
        final String? emailError = context
            .read<LoginBloc>()
            .state
            .emailPasswordLoginState
            ?.emailErrorMessage;
        final String? passwordError = context
            .read<LoginBloc>()
            .state
            .emailPasswordLoginState
            ?.passwordErrorMessage;

        if (emailError != null && emailError.isNotEmpty) {
          context.read<LoginBloc>().add(EmailErrorEvent(errorMessage: ''));
        }

        if (passwordError != null && passwordError.isNotEmpty) {
          context.read<LoginBloc>().add(PasswordErrorEvent(errorMessage: ''));
        }

        context.pushRoute(
          ForgotPasswordRoute(loginBloc: context.read<LoginBloc>()),
        );
      },
    );
  }
}

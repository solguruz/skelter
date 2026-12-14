import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skelter/constants/integration_test_keys.dart';
import 'package:skelter/i18n/localization.dart';
import 'package:skelter/presentation/signup/bloc/signup_bloc.dart';
import 'package:skelter/presentation/signup/bloc/signup_event.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class PasswordNextButton extends StatelessWidget {
  const PasswordNextButton({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isLoading = context.select<SignupBloc, bool>(
      (bloc) => bloc.state.isLoading,
    );

    final String confirmPassword = context.select<SignupBloc, String>(
      (bloc) => bloc.state.password,
    );

    final bool isPasswordValid = context.select<SignupBloc, bool>(
      (bloc) => (bloc.state.passwordStrengthLevel) >= 3,
    );

    return AppButton(
      key: keys.signupPage.signupPasswordNextButton,
      label: context.localization.next,
      foregroundColor: context.currentTheme.textNeutralLight,
      shouldSetFullWidth: true,
      size: .large,
      state: confirmPassword.isNotEmpty && isPasswordValid
          ? .normal
          : .disabled,
      isLoading: isLoading,
      onPressed: () {
        FocusManager.instance.primaryFocus?.unfocus();

        if (!isPasswordValid) {
          return;
        }

        context.read<SignupBloc>().add(SignupWithEmailEvent());
      },
    );
  }
}

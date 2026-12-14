import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:skelter/constants/integration_test_keys.dart';
import 'package:skelter/gen/assets.gen.dart';
import 'package:skelter/i18n/localization.dart';
import 'package:skelter/presentation/login/bloc/login_bloc.dart';
import 'package:skelter/presentation/login/bloc/login_events.dart';
import 'package:skelter/presentation/login/screens/login_with_phone_number/login_with_phone_number_screen.dart';
import 'package:skelter/routes.gr.dart';
import 'package:skelter/utils/extensions/build_context_ext.dart';
import 'package:skelter/utils/internet_connectivity_helper.dart';
import 'package:skelter/utils/theme/extension/theme_extension.dart';
import 'package:skelter/widgets/app_button/app_button.dart';

class MoreLoginOptionsButton extends StatelessWidget {
  const MoreLoginOptionsButton({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSignup = context.select<LoginBloc, bool>(
      (bloc) => bloc.state.isSignup,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: LoginWithPhoneNumberScreen.kHorizontalPadding,
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          AppButton(
            key: isSignup
                ? keys.signupPage.signupWithEmailButton
                : keys.signInPage.continueWithEmailButton,
            label: context.localization.continue_with_email,
            foregroundColor: context.currentTheme.textNeutralPrimary,
            shouldSetFullWidth: true,
            style: .outline,
            leftIcon: TablerIcons.mail,
            size: .extraLarge,
            backgroundColor: context.currentTheme.bgSurfaceBase2,
            onPressed: () {
              FocusManager.instance.primaryFocus?.unfocus();
              if (isSignup) {
                context.pushRoute(SignupWithEmailPasswordRoute());
              } else {
                context.read<LoginBloc>().add(
                  SelectLoginSignupTypeEvent(.EMAIL),
                );

                context.pushRoute(
                  LoginWithEmailPasswordRoute(
                    loginBloc: context.read<LoginBloc>(),
                  ),
                );
              }
            },
          ),
          const SizedBox(height: 16),
          AppButton(
            key: keys.signInPage.continueWithGoogleButton,
            label: context.localization.continue_with_google,
            foregroundColor: context.currentTheme.textNeutralPrimary,
            shouldSetFullWidth: true,
            style: .outline,
            leftIconPath: Assets.icons.google.path,
            size: .extraLarge,
            backgroundColor: context.currentTheme.bgSurfaceBase2,
            onPressed: () {
              FocusManager.instance.primaryFocus?.unfocus();
              final isConnected =
                  InternetConnectivityHelper().onConnectivityChange.value;

              if (!isConnected && context.mounted) {
                context.showSnackBar(
                  context.localization.no_internet_connection,
                );
                return;
              }
              context.read<LoginBloc>().add(
                SelectLoginSignupTypeEvent(.GOOGLE),
              );
              context.read<LoginBloc>().add(LoginWithGoogleEvent());
            },
          ),
          if (Platform.isIOS) ...[
            const SizedBox(height: 16),
            AppButton(
              label: context.localization.continue_with_apple,
              foregroundColor: context.currentTheme.textNeutralPrimary,
              shouldSetFullWidth: true,
              style: .outline,
              leftIconPath: Assets.icons.apple,
              size: .extraLarge,
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();
                final isConnected =
                    InternetConnectivityHelper().onConnectivityChange.value;

                if (!isConnected && context.mounted) {
                  context.showSnackBar(
                    context.localization.no_internet_connection,
                  );
                  return;
                }
                context.read<LoginBloc>().add(
                  SelectLoginSignupTypeEvent(.APPLE),
                );
                context.read<LoginBloc>().add(LoginWithAppleEvent());
              },
            ),
          ],
          const SizedBox(height: 16),
          AppButton(
            label: isSignup
                ? context.localization.login
                : context.localization.sign_up,
            shouldSetFullWidth: true,
            foregroundColor: context.currentTheme.textNeutralPrimary,
            style: .outline,
            size: .extraLarge,
            backgroundColor: context.currentTheme.bgSurfaceBase2,
            onPressed: () {
              context.read<LoginBloc>().add(
                EnableSignupModeEvent(isSignup: !isSignup),
              );
            },
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/components/ds_pill_text_form_field.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_strings.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({
    super.key,
    required this.onEmailChanged,
    required this.onPasswordChanged,
    required this.emailValidator,
    required this.passwordValidator,
    required this.onSubmit,
    required this.isLoading,
  });

  final ValueChanged<String> onEmailChanged;
  final ValueChanged<String> onPasswordChanged;
  final FormFieldValidator<String> emailValidator;
  final FormFieldValidator<String> passwordValidator;
  final VoidCallback onSubmit;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DsSpacing.md,
        vertical: DsSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            LoginStrings.emailLabel,
            style: DsTypography.labelSmall(
              scheme,
            ).copyWith(color: scheme.onSurface, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: DsSpacing.sm),
          DsPillTextFormField(
            hint: LoginStrings.emailHint,
            icon: Icons.person,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            onChanged: onEmailChanged,
            validator: emailValidator,
          ),
          const SizedBox(height: DsSpacing.md),
          Text(
            LoginStrings.passwordLabel,
            style: DsTypography.labelSmall(
              scheme,
            ).copyWith(color: scheme.onSurface, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: DsSpacing.sm),
          DsPillTextFormField(
            hint: LoginStrings.passwordHint,
            icon: Icons.lock,
            obscureText: true,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => onSubmit(),
            onChanged: onPasswordChanged,
            validator: passwordValidator,
          ),
          const SizedBox(height: DsSpacing.lg),
          SizedBox(
            height: DsSpacing.controlLg,
            child: FilledButton(
              onPressed: isLoading ? null : onSubmit,
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(DsSpacing.radiusPill),
                ),
              ),
              child: isLoading
                  ? SizedBox(
                      height: DsSpacing.iconMd,
                      width: DsSpacing.iconMd,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: scheme.onPrimary,
                      ),
                    )
                  : const Text(LoginStrings.submit),
            ),
          ),
          const SizedBox(height: DsSpacing.sm),
        ],
      ),
    );
  }
}

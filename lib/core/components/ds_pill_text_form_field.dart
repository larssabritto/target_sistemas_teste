import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';

class DsPillTextFormField extends StatelessWidget {
  const DsPillTextFormField({
    super.key,
    required this.hint,
    required this.icon,
    required this.onChanged,
    required this.validator,
    required this.textInputAction,
    this.keyboardType,
    this.obscureText = false,
    this.onFieldSubmitted,
  });

  final String hint;
  final IconData icon;
  final ValueChanged<String> onChanged;
  final FormFieldValidator<String> validator;
  final TextInputAction textInputAction;
  final TextInputType? keyboardType;
  final bool obscureText;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return TextFormField(
      keyboardType: keyboardType,
      obscureText: obscureText,
      onChanged: onChanged,
      validator: validator,
      textInputAction: textInputAction,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(
          icon,
          size: 16,
          color: scheme.onSurface.withValues(alpha: 0.5),
        ),
        filled: true,
        fillColor: DsColors.neutralLight,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: DsSpacing.sm + 2,
        ),
        hintStyle: DsTypography.labelSmall(
          scheme,
        ).copyWith(color: scheme.onSurface.withValues(alpha: 0.45)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide(color: scheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: BorderSide(color: scheme.secondaryContainer),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: DsColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(999),
          borderSide: const BorderSide(color: DsColors.error),
        ),
      ),
    );
  }
}

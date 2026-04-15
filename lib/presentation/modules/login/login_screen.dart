import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_controller.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/widgets/login_card.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/widgets/login_theme_tokens.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/login_view_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key, this.viewModel});

  final LoginViewModel? viewModel;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginViewModel _modeloVisao;
  final ControladorLogin _controlador = ControladorLogin();
  final GlobalKey<FormState> _chaveFormulario = GlobalKey<FormState>();
  late final VoidCallback _ouvinteResultadoSubmit;

  @override
  void initState() {
    super.initState();
    _modeloVisao = widget.viewModel ?? serviceLocator<LoginViewModel>();
    _ouvinteResultadoSubmit = () {
      if (!mounted) {
        return;
      }
      _controlador.onSubmitResult(context, _modeloVisao);
    };
    _modeloVisao.submitResult.addListener(_ouvinteResultadoSubmit);
  }

  @override
  void dispose() {
    _modeloVisao.submitResult.removeListener(_ouvinteResultadoSubmit);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.primary,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: DsSpacing.md,
              vertical: DsSpacing.lg,
            ),
            child: Form(
              key: _chaveFormulario,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    LoginStrings.title,
                    style: DsTypography.titleLarge(
                      scheme,
                    ).copyWith(color: DsColors.onPrimary, height: 1.05),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: DsSpacing.sm),
                  Text(
                    LoginStrings.subtitle,
                    style: DsTypography.bodyMedium(scheme).copyWith(
                      color: LoginThemeTokens.subtitle(scheme),
                      letterSpacing: 1.8,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: DsSpacing.xl),
                  Observer(
                    builder: (_) {
                      return LoginCard(
                        onEmailChanged: _modeloVisao.setEmail,
                        onPasswordChanged: _modeloVisao.setPassword,
                        emailValidator: _modeloVisao.validateEmail,
                        passwordValidator: _modeloVisao.validatePassword,
                        onSubmit: () => _controlador.submit(
                          _chaveFormulario,
                          _modeloVisao,
                        ),
                        isLoading: _modeloVisao.isLoading,
                      );
                    },
                  ),
                  const SizedBox(height: DsSpacing.lg),
                  Center(
                    child: Container(
                      width: DsSpacing.logoBadge,
                      height: DsSpacing.logoBadge,
                      decoration: BoxDecoration(
                        color: DsColors.neutralLight,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.12),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: Transform.scale(
                        scale: 2.8,
                        child: Image.asset(
                          'assets/images/logo.png',
                          height: 18,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: DsSpacing.lg),
                  Text(
                    LoginStrings.privacyPolicy,
                    style: DsTypography.labelSmall(scheme).copyWith(
                      color: LoginThemeTokens.footerPrimary(scheme),
                      decoration: TextDecoration.underline,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: DsSpacing.sm),
                  Text(
                    LoginStrings.copyright,
                    style: DsTypography.labelSmall(
                      scheme,
                    ).copyWith(
                      color: LoginThemeTokens.footerSecondary(scheme),
                      fontSize: 10,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

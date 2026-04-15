import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/routes/app_routes.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/login_view_model.dart';

class ControladorLogin {
  String _mensagemParaResultado(LoginResult resultado) {
    switch (resultado) {
      case LoginResult.invalidEmail:
      case LoginResult.invalidPassword:
        return LoginStrings.genericLoginError;
      case LoginResult.userNotFound:
        return LoginStrings.userNotFoundError;
      case LoginResult.wrongPassword:
        return LoginStrings.wrongPasswordError;
      case LoginResult.invalidCredential:
        return LoginStrings.invalidCredentialError;
      case LoginResult.tooManyRequests:
        return LoginStrings.tooManyRequestsError;
      case LoginResult.networkError:
        return LoginStrings.networkError;
      case LoginResult.authFailed:
        return LoginStrings.genericLoginError;
      case LoginResult.success:
        return '';
    }
  }

  Future<void> submit(
    GlobalKey<FormState> chaveFormulario,
    LoginViewModel modeloVisao,
  ) async {
    if (!(chaveFormulario.currentState?.validate() ?? false)) {
      return;
    }
    await modeloVisao.submit();
  }

  void onSubmitResult(BuildContext context, LoginViewModel modeloVisao) {
    final LoginResult? resultado = modeloVisao.submitResult.value;
    if (resultado == null) {
      return;
    }

    switch (resultado) {
      case LoginResult.success:
        Navigator.of(context).pushReplacementNamed(AppRoutes.dashboard);
        break;
      case LoginResult.invalidEmail:
      case LoginResult.invalidPassword:
      case LoginResult.userNotFound:
      case LoginResult.wrongPassword:
      case LoginResult.invalidCredential:
      case LoginResult.tooManyRequests:
      case LoginResult.networkError:
      case LoginResult.authFailed:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(_mensagemParaResultado(resultado))),
        );
        break;
    }

    modeloVisao.clearSubmitResult();
  }
}

import 'package:prova_conceito_target_sistemas/core/constants/app_strings.dart';

abstract final class TextoValidador {
  static String? validarObrigatorio(String texto) {
    if (texto.trim().isEmpty) {
      return AppStrings.erroTextoVazio;
    }
    return null;
  }
}

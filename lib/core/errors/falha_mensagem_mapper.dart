import 'package:prova_conceito_target_sistemas/core/constants/app_strings.dart';
import 'package:prova_conceito_target_sistemas/core/errors/failures.dart';

abstract final class FalhaMensagemMapper {
  static String mapear(Object erro) {
    if (erro is Falha) {
      return erro.mensagem;
    }
    return AppStrings.erroInesperado;
  }
}

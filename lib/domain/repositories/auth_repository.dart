import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';

abstract interface class AuthRepository {
  /// Resultado do fluxo de autenticação; erros de infraestrutura (ex.: Firebase) são traduzidos aqui.
  Future<LoginResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  });
}


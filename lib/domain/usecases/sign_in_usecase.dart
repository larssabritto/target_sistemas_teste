import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';

class SignInUseCase {
  SignInUseCase(this._authRepository);

  final AuthRepository _authRepository;

  Future<LoginResult> call({required String email, required String password}) {
    return _authRepository.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}


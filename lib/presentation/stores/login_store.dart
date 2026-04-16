import 'package:firebase_auth/firebase_auth.dart';
import 'package:mobx/mobx.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/sign_in_usecase.dart';

part 'login_store.g.dart';

class LoginStore = LoginStoreBase with _$LoginStore;

abstract class LoginStoreBase with Store {
  LoginStoreBase(this._signInUseCase);

  final SignInUseCase _signInUseCase;

  @observable
  String email = '';

  @observable
  String password = '';

  @observable
  bool isLoading = false;

  @action
  void setEmail(String value) => email = value;

  @action
  void setPassword(String value) => password = value;

  String? validateEmail(String? value) {
    final String current = value ?? email;
    if (current.trim().isEmpty) {
      return 'Obrigatório';
    }
    if (!_isValidEmail(current)) {
      return 'Informe um e-mail válido.';
    }
    return null;
  }

  String? validatePassword(String? value) {
    final String current = value ?? password;
    if (current.isEmpty) {
      return 'Obrigatório';
    }
    if (current.length < 3) {
      return 'A senha deve ter pelo menos 3 caracteres.';
    }
    return null;
  }

  @action
  Future<LoginResult> submit() async {
    isLoading = true;
    try {
      if (validateEmail(email) != null) {
        return LoginResult.invalidEmail;
      }
      if (validatePassword(password) != null) {
        return LoginResult.invalidPassword;
      }
      await _signInUseCase(
        email: email,
        password: password,
      );
      return LoginResult.success;
    } on FirebaseAuthException catch (error) {
      switch (error.code) {
        case 'user-not-found':
          return LoginResult.userNotFound;
        case 'wrong-password':
          return LoginResult.wrongPassword;
        case 'invalid-credential':
          return LoginResult.invalidCredential;
        case 'too-many-requests':
          return LoginResult.tooManyRequests;
        case 'network-request-failed':
          return LoginResult.networkError;
        default:
          return LoginResult.authFailed;
      }
    } on Object {
      return LoginResult.authFailed;
    } finally {
      isLoading = false;
    }
  }




  bool _isValidEmail(String value) {
    final String trimmed = value.trim();
    return trimmed.contains('@') && trimmed.length > 3;
  }
}

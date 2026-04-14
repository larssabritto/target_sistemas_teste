import 'package:mobx/mobx.dart';

part 'login_store.g.dart';

// ignore: library_private_types_in_public_api
class LoginStore = _LoginStore with _$LoginStore;

abstract class _LoginStore with Store {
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

  @action
  Future<String?> submit() async {
    isLoading = true;
    try {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (!_isValidEmail(email)) {
        return 'Informe um e-mail válido.';
      }
      if (password.length < 3) {
        return 'A senha deve ter pelo menos 3 caracteres.';
      }
      return null;
    } finally {
      isLoading = false;
    }
  }

  bool _isValidEmail(String value) {
    final String trimmed = value.trim();
    return trimmed.contains('@') && trimmed.length > 3;
  }
}

import 'package:flutter/foundation.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/presentation/stores/login_store.dart';

class LoginViewModel {
  LoginViewModel(this._store);

  final LoginStore _store;
  final ValueNotifier<LoginResult?> submitResult = ValueNotifier<LoginResult?>(
    null,
  );

  bool get isLoading => _store.isLoading;

  void setEmail(String value) => _store.setEmail(value);
  void setPassword(String value) => _store.setPassword(value);

  String? validateEmail(String? value) => _store.validateEmail(value);
  String? validatePassword(String? value) => _store.validatePassword(value);

  Future<void> submit() async {
    final LoginResult result = await _store.submit();
    submitResult.value = result;
  }

  void clearSubmitResult() {
    submitResult.value = null;
  }
}

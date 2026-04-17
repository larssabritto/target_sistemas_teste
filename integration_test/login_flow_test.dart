import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:integration_test/integration_test.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';
import 'package:prova_conceito_target_sistemas/firebase_options.dart';
import 'package:prova_conceito_target_sistemas/main.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/details/details_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/login/login_strings.dart';

/// No **Linux** (`integration_test -d linux`), o Firebase Auth não expõe os canais Pigeon
/// necessários (erro em `registerIdTokenListener`, app duplicada com mocks, etc.). Aqui o login
/// real fica desativado — usa-se *fake*. Para Firebase real, corre em **Android** ou **iOS**.
const String _integrationEmail = String.fromEnvironment(
  'INTEGRATION_TEST_EMAIL',
  defaultValue: '',
);
const String _integrationPassword = String.fromEnvironment(
  'INTEGRATION_TEST_PASSWORD',
  defaultValue: '',
);
const bool _forceFakeAuth = bool.fromEnvironment(
  'INTEGRATION_FORCE_FAKE_AUTH',
  defaultValue: false,
);

bool get _useRealFirebaseAuth =>
    !_forceFakeAuth &&
    _integrationEmail.isNotEmpty &&
    _integrationPassword.isNotEmpty &&
    defaultTargetPlatform != TargetPlatform.linux;

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<LoginResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async =>
      LoginResult.success;
}

Future<void> _bootstrapForTest() async {
  await GetIt.instance.reset();

  if (_useRealFirebaseAuth) {
    if (Firebase.apps.isEmpty) {
      // `firebase_options.dart` não define Linux; no CI (Ubuntu) usa-se Web.
      final FirebaseOptions options =
          defaultTargetPlatform == TargetPlatform.linux
          ? DefaultFirebaseOptions.web
          : DefaultFirebaseOptions.currentPlatform;
      await Firebase.initializeApp(options: options);
    }
    await initDependencies();
  } else {
    await initDependencies(authRepositoryOverride: _FakeAuthRepository());
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await _bootstrapForTest();
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('Faz login e navega para o dashboard', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    final Finder emailField = find.byType(TextFormField).first;
    final Finder passwordField = find.byType(TextFormField).last;

    final String email = _useRealFirebaseAuth
        ? _integrationEmail
        : 'teste@target.com';
    final String password = _useRealFirebaseAuth
        ? _integrationPassword
        : '1234';

    await tester.enterText(emailField, email);
    await tester.enterText(passwordField, password);
    await tester.tap(find.text(LoginStrings.submit));
    await tester.pumpAndSettle();

    expect(find.text(LoginStrings.title), findsNothing);
    expect(find.text(DetailsStrings.implementedRulesTitle), findsOneWidget);
  });

  testWidgets('Navega entre Dashboard, Editor e Detalhes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    final String email = _useRealFirebaseAuth
        ? _integrationEmail
        : 'teste@target.com';
    final String password = _useRealFirebaseAuth
        ? _integrationPassword
        : '1234';

    await tester.enterText(find.byType(TextFormField).first, email);
    await tester.enterText(find.byType(TextFormField).last, password);
    await tester.tap(find.text(LoginStrings.submit));
    await tester.pumpAndSettle();

    expect(find.text(DetailsStrings.implementedRulesTitle), findsOneWidget);

    await tester.tap(find.text('Editor'));
    await tester.pumpAndSettle();
    expect(find.text(HomeStrings.screenTitle), findsOneWidget);

    await tester.tap(find.text('Detalhes'));
    await tester.pumpAndSettle();
    expect(find.text(DetailsStrings.dynamicIndicatorsTitle), findsOneWidget);

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text(DetailsStrings.implementedRulesTitle), findsOneWidget);
  });
}

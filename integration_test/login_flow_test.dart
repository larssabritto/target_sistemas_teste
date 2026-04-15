import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:integration_test/integration_test.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';
import 'package:prova_conceito_target_sistemas/firebase_options.dart';
import 'package:prova_conceito_target_sistemas/main.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/details/details_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/home/home_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_strings.dart';

/// Credenciais via `--dart-define` (*CI* com *secrets* ou máquina local).
/// Se alguma estiver vazia, usa-se `AuthRepository` simulado (*fake*).
const String _integrationEmail = String.fromEnvironment(
  'INTEGRATION_TEST_EMAIL',
  defaultValue: '',
);
const String _integrationPassword = String.fromEnvironment(
  'INTEGRATION_TEST_PASSWORD',
  defaultValue: '',
);

bool get _useRealFirebaseAuth =>
    _integrationEmail.isNotEmpty && _integrationPassword.isNotEmpty;

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {}
}

Future<void> _bootstrapForTest() async {
  await GetIt.instance.reset();

  if (_useRealFirebaseAuth) {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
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

  testWidgets('Faz login e navega para home', (WidgetTester tester) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    final Finder emailField = find.byType(TextFormField).first;
    final Finder passwordField = find.byType(TextFormField).last;

    final String email = _useRealFirebaseAuth
        ? _integrationEmail
        : 'teste@target.com';
    final String password =
        _useRealFirebaseAuth ? _integrationPassword : '1234';

    await tester.enterText(emailField, email);
    await tester.enterText(passwordField, password);
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text(LoginStrings.title), findsNothing);
    expect(find.text(HomeStrings.screenTitle), findsOneWidget);
    expect(find.text(HomeStrings.draftLabel), findsOneWidget);
  });

  testWidgets('Navega entre Dashboard, Editor e Detalhes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    final String email = _useRealFirebaseAuth
        ? _integrationEmail
        : 'teste@target.com';
    final String password =
        _useRealFirebaseAuth ? _integrationPassword : '1234';

    await tester.enterText(find.byType(TextFormField).first, email);
    await tester.enterText(find.byType(TextFormField).last, password);
    await tester.tap(find.text(LoginStrings.submit));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.text(HomeStrings.screenTitle), findsOneWidget);

    await tester.tap(find.text('Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text(DetailsStrings.implementedRulesTitle), findsOneWidget);

    await tester.tap(find.text('Editor'));
    await tester.pumpAndSettle();
    expect(find.text(HomeStrings.screenTitle), findsOneWidget);

    await tester.tap(find.text('Detalhes'));
    await tester.pumpAndSettle();
    expect(find.text(DetailsStrings.dynamicIndicatorsTitle), findsOneWidget);
  });
}

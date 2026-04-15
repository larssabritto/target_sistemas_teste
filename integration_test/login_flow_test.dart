import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:integration_test/integration_test.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';
import 'package:prova_conceito_target_sistemas/main.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/details/details_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/home/home_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_strings.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {}
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await GetIt.instance.reset();
    await initDependencies(authRepositoryOverride: _FakeAuthRepository());
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('Faz login e navega para home', (WidgetTester tester) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    final Finder emailField = find.byType(TextFormField).first;
    final Finder passwordField = find.byType(TextFormField).last;

    await tester.enterText(emailField, 'teste@target.com');
    await tester.enterText(passwordField, '1234');
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text(LoginStrings.title), findsNothing);
    expect(find.text(HomeStrings.screenTitle), findsOneWidget);
    expect(find.text(HomeStrings.draftLabel), findsOneWidget);
  });

  testWidgets('Navega entre Dashboard, Editor e Detalhes', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'teste@target.com');
    await tester.enterText(find.byType(TextFormField).last, '1234');
    await tester.tap(find.text(LoginStrings.submit));
    await tester.pumpAndSettle(const Duration(seconds: 1));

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

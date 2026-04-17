import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';
import 'package:prova_conceito_target_sistemas/main.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Future<LoginResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async =>
      LoginResult.success;
}

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    await initDependencies(authRepositoryOverride: _FakeAuthRepository());
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('Exibe tela de login ao iniciar', (WidgetTester tester) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    expect(find.text('Target Sistemas'), findsOneWidget);
    expect(find.text('Desafio Técnico'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('Usuário'), findsOneWidget);
    expect(find.text('Senha'), findsOneWidget);
  });

  testWidgets('Valida campos obrigatórios no login', (WidgetTester tester) async {
    await tester.pumpWidget(const AppTeste());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();

    expect(find.text('Obrigatório'), findsNWidgets(2));
    expect(find.text('Entrar'), findsOneWidget);
  });
}

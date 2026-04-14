import 'package:flutter_desafio_login_grid_stats/core/di/injection_container.dart';
import 'package:flutter_desafio_login_grid_stats/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    await initDependencies();
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('Exibe tela de login ao iniciar', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}

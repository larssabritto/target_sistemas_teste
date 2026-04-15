import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/login/login_controller.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/login_view_model.dart';

class _MockLoginViewModel extends Mock implements LoginViewModel {}

void main() {
  group('ControladorLogin', () {
    late ControladorLogin controlador;
    late _MockLoginViewModel modeloVisao;

    setUp(() {
      controlador = ControladorLogin();
      modeloVisao = _MockLoginViewModel();
      when(() => modeloVisao.submit()).thenAnswer((_) async {});
    });

    testWidgets(
      'não deve chamar submit quando formulário é inválido',
      (WidgetTester tester) async {
        final GlobalKey<FormState> chaveFormulario = GlobalKey<FormState>();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Form(
                key: chaveFormulario,
                child: TextFormField(
                  validator: (_) => 'inválido',
                ),
              ),
            ),
          ),
        );

        await controlador.submit(chaveFormulario, modeloVisao);

        verifyNever(() => modeloVisao.submit());
      },
    );

    testWidgets(
      'deve chamar submit quando formulário é válido',
      (WidgetTester tester) async {
        final GlobalKey<FormState> chaveFormulario = GlobalKey<FormState>();

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Form(
                key: chaveFormulario,
                child: TextFormField(
                  validator: (_) => null,
                ),
              ),
            ),
          ),
        );

        await controlador.submit(chaveFormulario, modeloVisao);

        verify(() => modeloVisao.submit()).called(1);
      },
    );
  });
}

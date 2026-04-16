import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/home/home_controller.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/grid_view_model.dart';

class _MockGridViewModel extends Mock implements GridViewModel {}

void main() {
  group('ControladorHome', () {
    late ControladorHome controlador;
    late _MockGridViewModel modeloVisao;

    setUp(() {
      controlador = ControladorHome();
      modeloVisao = _MockGridViewModel();
      when(() => modeloVisao.adicionar(any())).thenAnswer((_) async {});
    });

    test('deve limpar draft quando adicionar não gera erro', () async {
      final TextEditingController controladorRascunho = TextEditingController(
        text: 'texto teste',
      );
      when(() => modeloVisao.mensagemErro).thenReturn(null);

      await controlador.enviarRascunho(controladorRascunho, modeloVisao);

      verify(() => modeloVisao.adicionar('texto teste')).called(1);
      expect(controladorRascunho.text, isEmpty);
      controladorRascunho.dispose();
    });

    test('não deve limpar draft quando adicionar gera erro', () async {
      final TextEditingController controladorRascunho = TextEditingController(
        text: 'texto teste',
      );
      when(() => modeloVisao.mensagemErro).thenReturn('erro');

      await controlador.enviarRascunho(controladorRascunho, modeloVisao);

      verify(() => modeloVisao.adicionar('texto teste')).called(1);
      expect(controladorRascunho.text, 'texto teste');
      controladorRascunho.dispose();
    });
  });
}

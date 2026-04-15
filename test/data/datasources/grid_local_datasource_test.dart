import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:prova_conceito_target_sistemas/data/datasources/grid_local_datasource.dart';
import 'package:prova_conceito_target_sistemas/data/services/grid_persistence_service.dart';

class _ServicoPersistenciaGradeFake implements ServicoPersistenciaGrade {
  final Map<String, List<String>> _armazenamento = <String, List<String>>{};

  @override
  Future<List<String>> ler(String chave) async {
    return List<String>.from(_armazenamento[chave] ?? <String>[]);
  }

  @override
  Future<void> salvar(String chave, List<String> valores) async {
    _armazenamento[chave] = List<String>.from(valores);
  }
}

void main() {
  group('GridLocalDataSourceImpl', () {
    test('deve adicionar, atualizar e remover item persistindo em memória', () async {
      final servico = _ServicoPersistenciaGradeFake();
      final fonteDados = GridLocalDataSourceImpl(servico);

      await fonteDados.adicionarItem('primeiro');
      final itensAdicionados = await fonteDados.obterItens();
      expect(itensAdicionados, hasLength(1));
      expect(itensAdicionados.first.text, 'primeiro');

      final id = itensAdicionados.first.id;
      await fonteDados.atualizarItem(id, 'alterado');
      final itensAtualizados = await fonteDados.obterItens();
      expect(itensAtualizados.first.text, 'alterado');
      expect(itensAtualizados.first.editCount, 1);

      await fonteDados.removerItem(id);
      final itensVazios = await fonteDados.obterItens();
      expect(itensVazios, isEmpty);
    });

    test('deve carregar dados já existentes no armazenamento', () async {
      final servico = _ServicoPersistenciaGradeFake();
      final agora = DateTime.now().toIso8601String();
      await servico.salvar('grid_items', <String>[
        jsonEncode(<String, dynamic>{
          'id': 'abc',
          'text': 'carregado',
          'createdAt': agora,
          'lastModifiedAt': agora,
          'editCount': 0,
        }),
      ]);
      final fonteDados = GridLocalDataSourceImpl(servico);

      final itens = await fonteDados.obterItens();

      expect(itens, hasLength(1));
      expect(itens.first.id, 'abc');
      expect(itens.first.text, 'carregado');
    });
  });
}

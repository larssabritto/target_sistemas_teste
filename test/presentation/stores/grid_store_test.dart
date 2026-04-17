import 'package:flutter_test/flutter_test.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/add_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/delete_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/get_grid_items_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/update_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/presentation/stores/grid_store.dart';

class _RepositorioGradeFake implements GridRepository {
  final List<GridItemEntity> _itens = <GridItemEntity>[];
  int _contadorId = 0;

  @override
  Future<void> adicionarItem(String texto) async {
    final DateTime agora = DateTime.now();
    _contadorId++;
    _itens.add(
      GridItemEntity(
        id: _contadorId.toString(),
        text: texto,
        createdAt: agora,
        lastModifiedAt: agora,
        editCount: 0,
      ),
    );
  }

  @override
  Future<void> atualizarItem(String id, String texto) async {
    final int indice = _itens.indexWhere((GridItemEntity e) => e.id == id);
    if (indice < 0) {
      return;
    }
    final GridItemEntity atual = _itens[indice];
    _itens[indice] = atual.copyWith(
      text: texto,
      lastModifiedAt: DateTime.now(),
      editCount: atual.editCount + 1,
    );
  }

  @override
  Future<List<GridItemEntity>> obterItens() async {
    return List<GridItemEntity>.of(_itens);
  }

  @override
  Future<void> removerItem(String id) async {
    _itens.removeWhere((GridItemEntity e) => e.id == id);
  }
}

void main() {
  group('GridStore', () {
    late GridStore store;

    setUp(() {
      final repositorio = _RepositorioGradeFake();
      store = GridStore(
        obterItens: ObterItensGradeUseCase(repositorio),
        adicionarItem: AdicionarItemGradeUseCase(repositorio),
        atualizarItem: AtualizarItemGradeUseCase(repositorio),
        removerItem: RemoverItemGradeUseCase(repositorio),
      );
    });

    test('adicionar com texto vazio deve setar mensagemErro', () async {
      await store.adicionar('   ');

      expect(store.mensagemErro, isNotNull);
      expect(store.itens, isEmpty);
    });

    test('atualizar com texto válido deve atualizar corretamente', () async {
      await store.adicionar('abc');
      final String id = store.itens.first.id;

      await store.atualizar(id, 'xyz');

      expect(store.itens.first.text, 'xyz');
      expect(store.itens.first.editCount, 1);
    });

    test('remover deve excluir item e atualizar lista', () async {
      await store.adicionar('um');
      final String id = store.itens.first.id;

      await store.remover(id);

      expect(store.itens, isEmpty);
    });

    test('contagemLetrasDigitos deve contar letras e dígitos', () async {
      await store.adicionar('ab12');
      await store.adicionar('c3');

      final ContagemLetrasDigitos contagem = store.contagemLetrasDigitos;

      expect(contagem.letras, 3);
      expect(contagem.digitos, 3);
    });
  });
}

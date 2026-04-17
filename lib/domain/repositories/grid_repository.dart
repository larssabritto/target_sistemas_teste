import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';

abstract interface class GridRepository {
  Future<List<GridItemEntity>> obterItens();

  Future<void> adicionarItem(String texto);

  Future<void> atualizarItem(String id, String texto);

  Future<void> removerItem(String id);
}

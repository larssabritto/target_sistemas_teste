import 'package:prova_conceito_target_sistemas/domain/entities/grid_item.dart';

abstract class GridRepository {
  Future<List<GridItem>> obterItens();

  Future<void> adicionarItem(String texto);

  Future<void> atualizarItem(String id, String texto);

  Future<void> removerItem(String id);
}

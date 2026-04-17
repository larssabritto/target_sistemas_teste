import 'package:prova_conceito_target_sistemas/data/datasources/grid_local_datasource.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';

class GridRepositoryImpl implements GridRepository {
  GridRepositoryImpl(this._fonteLocal);

  final GridLocalDataSource _fonteLocal;

  @override
  Future<List<GridItemEntity>> obterItens() => _fonteLocal.obterItens();

  @override
  Future<void> adicionarItem(String texto) => _fonteLocal.adicionarItem(texto);

  @override
  Future<void> atualizarItem(String id, String texto) =>
      _fonteLocal.atualizarItem(id, texto);

  @override
  Future<void> removerItem(String id) => _fonteLocal.removerItem(id);
}

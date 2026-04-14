import 'package:flutter_desafio_login_grid_stats/data/datasources/grid_local_datasource.dart';
import 'package:flutter_desafio_login_grid_stats/domain/entities/grid_item.dart';
import 'package:flutter_desafio_login_grid_stats/domain/repositories/grid_repository.dart';

class GridRepositoryImpl implements GridRepository {
  GridRepositoryImpl(this._local);

  final GridLocalDataSource _local;

  @override
  Future<List<GridItem>> getItems() => _local.getItems();

  @override
  Future<void> addItem(String text) => _local.addItem(text);

  @override
  Future<void> updateItem(String id, String text) =>
      _local.updateItem(id, text);

  @override
  Future<void> deleteItem(String id) => _local.deleteItem(id);
}

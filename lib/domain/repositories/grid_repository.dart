import 'package:flutter_desafio_login_grid_stats/domain/entities/grid_item.dart';

abstract class GridRepository {
  Future<List<GridItem>> getItems();

  Future<void> addItem(String text);

  Future<void> updateItem(String id, String text);

  Future<void> deleteItem(String id);
}

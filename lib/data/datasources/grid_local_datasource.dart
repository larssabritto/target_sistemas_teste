import 'package:flutter_desafio_login_grid_stats/domain/entities/grid_item.dart';

abstract class GridLocalDataSource {
  Future<List<GridItem>> getItems();

  Future<void> addItem(String text);

  Future<void> updateItem(String id, String text);

  Future<void> deleteItem(String id);
}

class GridLocalDataSourceImpl implements GridLocalDataSource {
  final List<GridItem> _items = <GridItem>[];

  String _newId() => DateTime.now().microsecondsSinceEpoch.toString();

  @override
  Future<List<GridItem>> getItems() async =>
      List<GridItem>.unmodifiable(_items);

  @override
  Future<void> addItem(String text) async {
    final DateTime now = DateTime.now();
    _items.add(
      GridItem(
        id: _newId(),
        text: text,
        createdAt: now,
        lastModifiedAt: now,
        editCount: 0,
      ),
    );
  }

  @override
  Future<void> updateItem(String id, String text) async {
    final int index = _items.indexWhere((GridItem e) => e.id == id);
    if (index < 0) {
      return;
    }
    final GridItem current = _items[index];
    _items[index] = current.copyWith(
      text: text,
      lastModifiedAt: DateTime.now(),
      editCount: current.editCount + 1,
    );
  }

  @override
  Future<void> deleteItem(String id) async {
    _items.removeWhere((GridItem e) => e.id == id);
  }
}

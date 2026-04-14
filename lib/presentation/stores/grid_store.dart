import 'package:flutter_desafio_login_grid_stats/domain/entities/grid_item.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/add_grid_item_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/delete_grid_item_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/get_grid_items_usecase.dart';
import 'package:flutter_desafio_login_grid_stats/domain/usecases/update_grid_item_usecase.dart';
import 'package:mobx/mobx.dart';

part 'grid_store.g.dart';

class LetterDigitCount {
  const LetterDigitCount({required this.letters, required this.digits});

  final int letters;
  final int digits;
}

// ignore: library_private_types_in_public_api
class GridStore = _GridStore with _$GridStore;

abstract class _GridStore with Store {
  _GridStore({
    required GetGridItemsUseCase getItems,
    required AddGridItemUseCase addItem,
    required UpdateGridItemUseCase updateItem,
    required DeleteGridItemUseCase deleteItem,
  })  : _getItems = getItems,
        _addItem = addItem,
        _updateItem = updateItem,
        _deleteItem = deleteItem;

  final GetGridItemsUseCase _getItems;
  final AddGridItemUseCase _addItem;
  final UpdateGridItemUseCase _updateItem;
  final DeleteGridItemUseCase _deleteItem;

  @observable
  ObservableList<GridItem> items = ObservableList<GridItem>();

  @observable
  String? errorMessage;

  @computed
  int get rowCount => items.length;

  @computed
  int get totalEdits =>
      items.fold<int>(0, (int sum, GridItem e) => sum + e.editCount);

  @computed
  int get totalCharacters =>
      items.fold<int>(0, (int sum, GridItem e) => sum + e.text.length);

  @computed
  LetterDigitCount get letterDigitCount {
    int letters = 0;
    int digits = 0;
    for (final GridItem item in items) {
      for (int i = 0; i < item.text.length; i++) {
        final int c = item.text.codeUnitAt(i);
        if (_isLetter(c)) {
          letters++;
        } else if (_isDigit(c)) {
          digits++;
        }
      }
    }
    return LetterDigitCount(letters: letters, digits: digits);
  }

  @action
  Future<void> load() async {
    errorMessage = null;
    try {
      final List<GridItem> list = await _getItems();
      items = ObservableList<GridItem>.of(list);
    } on Object catch (e) {
      errorMessage = e.toString();
    }
  }

  @action
  Future<void> add(String text) async {
    errorMessage = null;
    try {
      await _addItem(text);
      await load();
    } on Object catch (e) {
      errorMessage = e.toString();
    }
  }

  @action
  Future<void> update(String id, String text) async {
    errorMessage = null;
    try {
      await _updateItem(id, text);
      await load();
    } on Object catch (e) {
      errorMessage = e.toString();
    }
  }

  @action
  Future<void> delete(String id) async {
    errorMessage = null;
    try {
      await _deleteItem(id);
      await load();
    } on Object catch (e) {
      errorMessage = e.toString();
    }
  }

  bool _isLetter(int codeUnit) {
    return (codeUnit >= 65 && codeUnit <= 90) ||
        (codeUnit >= 97 && codeUnit <= 122);
  }

  bool _isDigit(int codeUnit) => codeUnit >= 48 && codeUnit <= 57;
}

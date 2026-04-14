import 'package:flutter_desafio_login_grid_stats/domain/entities/grid_item.dart';
import 'package:flutter_desafio_login_grid_stats/domain/repositories/grid_repository.dart';

class GetGridItemsUseCase {
  GetGridItemsUseCase(this._repository);

  final GridRepository _repository;

  Future<List<GridItem>> call() => _repository.getItems();
}

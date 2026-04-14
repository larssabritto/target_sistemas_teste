import 'package:flutter_desafio_login_grid_stats/domain/repositories/grid_repository.dart';

class DeleteGridItemUseCase {
  DeleteGridItemUseCase(this._repository);

  final GridRepository _repository;

  Future<void> call(String id) => _repository.deleteItem(id);
}

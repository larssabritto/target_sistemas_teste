import 'package:flutter_desafio_login_grid_stats/domain/repositories/grid_repository.dart';

class UpdateGridItemUseCase {
  UpdateGridItemUseCase(this._repository);

  final GridRepository _repository;

  Future<void> call(String id, String text) =>
      _repository.updateItem(id, text);
}

import 'package:flutter_desafio_login_grid_stats/domain/repositories/grid_repository.dart';

class AddGridItemUseCase {
  AddGridItemUseCase(this._repository);

  final GridRepository _repository;

  Future<void> call(String text) => _repository.addItem(text);
}

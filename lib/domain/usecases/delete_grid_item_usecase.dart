import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';

class RemoverItemGradeUseCase {
  RemoverItemGradeUseCase(this._repositorio);

  final GridRepository _repositorio;

  Future<void> call(String id) => _repositorio.removerItem(id);
}

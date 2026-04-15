import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';

class AtualizarItemGradeUseCase {
  AtualizarItemGradeUseCase(this._repositorio);

  final GridRepository _repositorio;

  Future<void> call(String id, String texto) =>
      _repositorio.atualizarItem(id, texto);
}

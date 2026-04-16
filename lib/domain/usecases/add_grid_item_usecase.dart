import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';

class AdicionarItemGradeUseCase {
  AdicionarItemGradeUseCase(this._repositorio);

  final GridRepository _repositorio;

  Future<void> call(String texto) => _repositorio.adicionarItem(texto);
}

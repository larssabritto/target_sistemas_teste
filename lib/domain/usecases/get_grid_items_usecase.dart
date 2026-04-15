import 'package:prova_conceito_target_sistemas/domain/entities/grid_item.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/grid_repository.dart';

class ObterItensGradeUseCase {
  ObterItensGradeUseCase(this._repositorio);

  final GridRepository _repositorio;

  Future<List<GridItem>> call() => _repositorio.obterItens();
}

import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/presentation/stores/grid_store.dart';

class GridViewModel {
  GridViewModel(this._loja);

  final GridStore _loja;

  List<GridItemEntity> get itens => _loja.itens;
  String? get mensagemErro => _loja.mensagemErro;
  int get contagemLinhas => _loja.contagemLinhas;
  int get totalEdicoes => _loja.totalEdicoes;
  int get totalCaracteres => _loja.totalCaracteres;
  ContagemLetrasDigitos get contagemLetrasDigitos => _loja.contagemLetrasDigitos;

  Future<void> carregar() => _loja.carregar();
  Future<void> adicionar(String texto) => _loja.adicionar(texto);
  Future<void> atualizar(String id, String texto) => _loja.atualizar(id, texto);
  Future<void> remover(String id) => _loja.remover(id);
}

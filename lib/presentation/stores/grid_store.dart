import 'package:mobx/mobx.dart';
import 'package:prova_conceito_target_sistemas/core/errors/falha_mensagem_mapper.dart';
import 'package:prova_conceito_target_sistemas/core/validators/texto_validador.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/add_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/delete_grid_item_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/get_grid_items_usecase.dart';
import 'package:prova_conceito_target_sistemas/domain/usecases/update_grid_item_usecase.dart';

part 'grid_store.g.dart';

class ContagemLetrasDigitos {
  const ContagemLetrasDigitos({required this.letras, required this.digitos});

  final int letras;
  final int digitos;
}

class GridStore = GridStoreBase with _$GridStore;

abstract class GridStoreBase with Store {
  GridStoreBase({
    required ObterItensGradeUseCase obterItens,
    required AdicionarItemGradeUseCase adicionarItem,
    required AtualizarItemGradeUseCase atualizarItem,
    required RemoverItemGradeUseCase removerItem,
  }) : _obterItens = obterItens,
       _adicionarItem = adicionarItem,
       _atualizarItem = atualizarItem,
       _removerItem = removerItem;

  final ObterItensGradeUseCase _obterItens;
  final AdicionarItemGradeUseCase _adicionarItem;
  final AtualizarItemGradeUseCase _atualizarItem;
  final RemoverItemGradeUseCase _removerItem;
  @observable
  ObservableList<GridItemEntity> itens = ObservableList<GridItemEntity>();

  @observable
  String? mensagemErro;

  @computed
  int get contagemLinhas => itens.length;

  @computed
  int get totalEdicoes =>
      itens.fold<int>(0, (int soma, GridItemEntity e) => soma + e.editCount);

  @computed
  int get totalCaracteres =>
      itens.fold<int>(0, (int soma, GridItemEntity e) => soma + e.text.length);

  @computed
  ContagemLetrasDigitos get contagemLetrasDigitos {
    int letras = 0;
    int digitos = 0;
    for (final GridItemEntity item in itens) {
      for (int i = 0; i < item.text.length; i++) {
        final int c = item.text.codeUnitAt(i);
        if (_ehLetra(c)) {
          letras++;
        } else if (_ehDigito(c)) {
          digitos++;
        }
      }
    }
    return ContagemLetrasDigitos(letras: letras, digitos: digitos);
  }

  @action
  Future<void> carregar() async {
    mensagemErro = null;
    try {
      final List<GridItemEntity> lista = await _obterItens();
      itens = ObservableList<GridItemEntity>.of(lista);
    } on Object catch (erro) {
      mensagemErro = FalhaMensagemMapper.mapear(erro);
    }
  }

  @action
  Future<void> adicionar(String texto) async {
    mensagemErro = null;
    final String? erroValidacao = TextoValidador.validarObrigatorio(texto);
    if (erroValidacao != null) {
      mensagemErro = erroValidacao;
      return;
    }
    final String textoSanitizado = texto.trim();
    try {
      await _adicionarItem(textoSanitizado);
      await carregar();
    } on Object catch (erro) {
      mensagemErro = FalhaMensagemMapper.mapear(erro);
    }
  }

  @action
  Future<void> atualizar(String id, String texto) async {
    mensagemErro = null;
    final String? erroValidacao = TextoValidador.validarObrigatorio(texto);
    if (erroValidacao != null) {
      mensagemErro = erroValidacao;
      return;
    }
    final String textoSanitizado = texto.trim();
    try {
      await _atualizarItem(id, textoSanitizado);
      await carregar();
    } on Object catch (erro) {
      mensagemErro = FalhaMensagemMapper.mapear(erro);
    }
  }

  @action
  Future<void> remover(String id) async {
    mensagemErro = null;
    try {
      await _removerItem(id);
      await carregar();
    } on Object catch (erro) {
      mensagemErro = FalhaMensagemMapper.mapear(erro);
    }
  }

  bool _ehLetra(int codeUnit) {
    return (codeUnit >= 65 && codeUnit <= 90) ||
        (codeUnit >= 97 && codeUnit <= 122);
  }

  bool _ehDigito(int codeUnit) => codeUnit >= 48 && codeUnit <= 57;
}

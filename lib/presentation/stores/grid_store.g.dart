// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grid_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$GridStore on GridStoreBase, Store {
  Computed<int>? _$contagemLinhasComputed;

  @override
  int get contagemLinhas => (_$contagemLinhasComputed ??= Computed<int>(
    () => super.contagemLinhas,
    name: 'GridStoreBase.contagemLinhas',
  )).value;
  Computed<int>? _$totalEdicoesComputed;

  @override
  int get totalEdicoes => (_$totalEdicoesComputed ??= Computed<int>(
    () => super.totalEdicoes,
    name: 'GridStoreBase.totalEdicoes',
  )).value;
  Computed<int>? _$totalCaracteresComputed;

  @override
  int get totalCaracteres => (_$totalCaracteresComputed ??= Computed<int>(
    () => super.totalCaracteres,
    name: 'GridStoreBase.totalCaracteres',
  )).value;
  Computed<ContagemLetrasDigitos>? _$contagemLetrasDigitosComputed;

  @override
  ContagemLetrasDigitos get contagemLetrasDigitos =>
      (_$contagemLetrasDigitosComputed ??= Computed<ContagemLetrasDigitos>(
        () => super.contagemLetrasDigitos,
        name: 'GridStoreBase.contagemLetrasDigitos',
      )).value;

  late final _$itensAtom = Atom(name: 'GridStoreBase.itens', context: context);

  @override
  ObservableList<GridItemEntity> get itens {
    _$itensAtom.reportRead();
    return super.itens;
  }

  @override
  set itens(ObservableList<GridItemEntity> value) {
    _$itensAtom.reportWrite(value, super.itens, () {
      super.itens = value;
    });
  }

  late final _$mensagemErroAtom = Atom(
    name: 'GridStoreBase.mensagemErro',
    context: context,
  );

  @override
  String? get mensagemErro {
    _$mensagemErroAtom.reportRead();
    return super.mensagemErro;
  }

  @override
  set mensagemErro(String? value) {
    _$mensagemErroAtom.reportWrite(value, super.mensagemErro, () {
      super.mensagemErro = value;
    });
  }

  late final _$carregarAsyncAction = AsyncAction(
    'GridStoreBase.carregar',
    context: context,
  );

  @override
  Future<void> carregar() {
    return _$carregarAsyncAction.run(() => super.carregar());
  }

  late final _$adicionarAsyncAction = AsyncAction(
    'GridStoreBase.adicionar',
    context: context,
  );

  @override
  Future<void> adicionar(String texto) {
    return _$adicionarAsyncAction.run(() => super.adicionar(texto));
  }

  late final _$atualizarAsyncAction = AsyncAction(
    'GridStoreBase.atualizar',
    context: context,
  );

  @override
  Future<void> atualizar(String id, String texto) {
    return _$atualizarAsyncAction.run(() => super.atualizar(id, texto));
  }

  late final _$removerAsyncAction = AsyncAction(
    'GridStoreBase.remover',
    context: context,
  );

  @override
  Future<void> remover(String id) {
    return _$removerAsyncAction.run(() => super.remover(id));
  }

  @override
  String toString() {
    return '''
itens: ${itens},
mensagemErro: ${mensagemErro},
contagemLinhas: ${contagemLinhas},
totalEdicoes: ${totalEdicoes},
totalCaracteres: ${totalCaracteres},
contagemLetrasDigitos: ${contagemLetrasDigitos}
    ''';
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grid_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$GridStore on _GridStore, Store {
  Computed<int>? _$rowCountComputed;

  @override
  int get rowCount => (_$rowCountComputed ??= Computed<int>(
    () => super.rowCount,
    name: '_GridStore.rowCount',
  )).value;
  Computed<int>? _$totalEditsComputed;

  @override
  int get totalEdits => (_$totalEditsComputed ??= Computed<int>(
    () => super.totalEdits,
    name: '_GridStore.totalEdits',
  )).value;
  Computed<int>? _$totalCharactersComputed;

  @override
  int get totalCharacters => (_$totalCharactersComputed ??= Computed<int>(
    () => super.totalCharacters,
    name: '_GridStore.totalCharacters',
  )).value;
  Computed<LetterDigitCount>? _$letterDigitCountComputed;

  @override
  LetterDigitCount get letterDigitCount =>
      (_$letterDigitCountComputed ??= Computed<LetterDigitCount>(
        () => super.letterDigitCount,
        name: '_GridStore.letterDigitCount',
      )).value;

  late final _$itemsAtom = Atom(name: '_GridStore.items', context: context);

  @override
  ObservableList<GridItem> get items {
    _$itemsAtom.reportRead();
    return super.items;
  }

  @override
  set items(ObservableList<GridItem> value) {
    _$itemsAtom.reportWrite(value, super.items, () {
      super.items = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_GridStore.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$loadAsyncAction = AsyncAction(
    '_GridStore.load',
    context: context,
  );

  @override
  Future<void> load() {
    return _$loadAsyncAction.run(() => super.load());
  }

  late final _$addAsyncAction = AsyncAction('_GridStore.add', context: context);

  @override
  Future<void> add(String text) {
    return _$addAsyncAction.run(() => super.add(text));
  }

  late final _$updateAsyncAction = AsyncAction(
    '_GridStore.update',
    context: context,
  );

  @override
  Future<void> update(String id, String text) {
    return _$updateAsyncAction.run(() => super.update(id, text));
  }

  late final _$deleteAsyncAction = AsyncAction(
    '_GridStore.delete',
    context: context,
  );

  @override
  Future<void> delete(String id) {
    return _$deleteAsyncAction.run(() => super.delete(id));
  }

  @override
  String toString() {
    return '''
items: ${items},
errorMessage: ${errorMessage},
rowCount: ${rowCount},
totalEdits: ${totalEdits},
totalCharacters: ${totalCharacters},
letterDigitCount: ${letterDigitCount}
    ''';
  }
}

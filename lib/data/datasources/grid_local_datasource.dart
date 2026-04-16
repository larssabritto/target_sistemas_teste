import 'dart:convert';

import 'package:prova_conceito_target_sistemas/data/dto/grid_item_dto.dart';
import 'package:prova_conceito_target_sistemas/data/services/grid_persistence_service.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item.dart';

abstract class GridLocalDataSource {
  Future<List<GridItem>> obterItens();

  Future<void> adicionarItem(String texto);

  Future<void> atualizarItem(String id, String texto);

  Future<void> removerItem(String id);
}

class GridLocalDataSourceImpl implements GridLocalDataSource {
  GridLocalDataSourceImpl(this._servicoPersistencia);

  static const String _chaveArmazenamento = 'grid_items';
  final ServicoPersistenciaGrade _servicoPersistencia;
  final List<GridItem> _itens = <GridItem>[];
  bool _inicializado = false;

  String _novoId() => DateTime.now().microsecondsSinceEpoch.toString();

  Future<void> _garantirInicializacao() async {
    if (_inicializado) {
      return;
    }
    final List<String> dadosBrutos = await _servicoPersistencia.ler(
      _chaveArmazenamento,
    );
    _itens
      ..clear()
      ..addAll(
        dadosBrutos
            .map((String e) => jsonDecode(e) as Map<String, dynamic>)
            .map(ItemGradeDto.fromJson)
            .map((ItemGradeDto dto) => dto.toEntity()),
      );
    _inicializado = true;
  }

  Future<void> _persistir() async {
    final List<String> dadosBrutos = _itens
        .map(ItemGradeDto.fromEntity)
        .map((ItemGradeDto dto) => jsonEncode(dto.toJson()))
        .toList();
    await _servicoPersistencia.salvar(_chaveArmazenamento, dadosBrutos);
  }

  @override
  Future<List<GridItem>> obterItens() async {
    await _garantirInicializacao();
    return List<GridItem>.unmodifiable(_itens);
  }

  @override
  Future<void> adicionarItem(String texto) async {
    await _garantirInicializacao();
    final DateTime agora = DateTime.now();
    _itens.add(
      GridItem(
        id: _novoId(),
        text: texto,
        createdAt: agora,
        lastModifiedAt: agora,
        editCount: 0,
      ),
    );
    await _persistir();
  }

  @override
  Future<void> atualizarItem(String id, String texto) async {
    await _garantirInicializacao();
    final int indice = _itens.indexWhere((GridItem e) => e.id == id);
    if (indice < 0) {
      return;
    }
    final GridItem atual = _itens[indice];
    _itens[indice] = atual.copyWith(
      text: texto,
      lastModifiedAt: DateTime.now(),
      editCount: atual.editCount + 1,
    );
    await _persistir();
  }

  @override
  Future<void> removerItem(String id) async {
    await _garantirInicializacao();
    _itens.removeWhere((GridItem e) => e.id == id);
    await _persistir();
  }
}

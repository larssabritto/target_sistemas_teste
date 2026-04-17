import 'dart:convert';

import 'package:prova_conceito_target_sistemas/data/mappers/grid_item_json_mapper.dart';
import 'package:prova_conceito_target_sistemas/data/services/grid_persistence_service.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';

abstract class GridLocalDataSource {
  Future<List<GridItemEntity>> obterItens();

  Future<void> adicionarItem(String texto);

  Future<void> atualizarItem(String id, String texto);

  Future<void> removerItem(String id);
}

class GridLocalDataSourceImpl implements GridLocalDataSource {
  GridLocalDataSourceImpl(this._servicoPersistencia);

  static const String _chaveArmazenamento = 'grid_items';
  final ServicoPersistenciaGrade _servicoPersistencia;
  final List<GridItemEntity> _itens = <GridItemEntity>[];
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
            .map(gridItemEntityFromJson),
      );
    _inicializado = true;
  }

  Future<void> _persistir() async {
    final List<String> dadosBrutos = _itens
        .map((GridItemEntity e) => jsonEncode(gridItemEntityToJson(e)))
        .toList();
    await _servicoPersistencia.salvar(_chaveArmazenamento, dadosBrutos);
  }

  @override
  Future<List<GridItemEntity>> obterItens() async {
    await _garantirInicializacao();
    return List<GridItemEntity>.unmodifiable(_itens);
  }

  @override
  Future<void> adicionarItem(String texto) async {
    await _garantirInicializacao();
    final DateTime agora = DateTime.now();
    _itens.add(
      GridItemEntity(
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
    final int indice = _itens.indexWhere((GridItemEntity e) => e.id == id);
    if (indice < 0) {
      return;
    }
    final GridItemEntity atual = _itens[indice];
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
    _itens.removeWhere((GridItemEntity e) => e.id == id);
    await _persistir();
  }
}

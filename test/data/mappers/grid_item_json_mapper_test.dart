import 'package:flutter_test/flutter_test.dart';
import 'package:prova_conceito_target_sistemas/core/errors/failures.dart';
import 'package:prova_conceito_target_sistemas/data/mappers/grid_item_json_mapper.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';

void main() {
  group('gridItemJsonMapper', () {
    test('deve serializar e desserializar GridItemEntity sem perder dados', () {
      final entidade = GridItemEntity(
        id: '1',
        text: 'abc123',
        createdAt: DateTime.parse('2026-01-01T10:00:00.000'),
        lastModifiedAt: DateTime.parse('2026-01-02T11:00:00.000'),
        editCount: 2,
      );

      final json = gridItemEntityToJson(entidade);
      final restaurado = gridItemEntityFromJson(json);

      expect(restaurado.id, entidade.id);
      expect(restaurado.text, entidade.text);
      expect(restaurado.createdAt, entidade.createdAt);
      expect(restaurado.lastModifiedAt, entidade.lastModifiedAt);
      expect(restaurado.editCount, entidade.editCount);
    });

    test('deve lançar FalhaSerializacao quando json for inválido', () {
      final invalido = <String, dynamic>{'id': '1'};

      expect(
        () => gridItemEntityFromJson(invalido),
        throwsA(isA<FalhaSerializacao>()),
      );
    });
  });
}

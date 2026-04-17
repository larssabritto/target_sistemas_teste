import 'package:prova_conceito_target_sistemas/core/errors/failures.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';

/// Serialização JSON para persistência local — a entidade de negócio é [GridItemEntity].
GridItemEntity gridItemEntityFromJson(Map<String, dynamic> json) {
  try {
    return GridItemEntity(
      id: json['id'] as String,
      text: json['text'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastModifiedAt: DateTime.parse(json['lastModifiedAt'] as String),
      editCount: json['editCount'] as int,
    );
  } on Object {
    throw const FalhaSerializacao();
  }
}

Map<String, dynamic> gridItemEntityToJson(GridItemEntity entidade) {
  try {
    return <String, dynamic>{
      'id': entidade.id,
      'text': entidade.text,
      'createdAt': entidade.createdAt.toIso8601String(),
      'lastModifiedAt': entidade.lastModifiedAt.toIso8601String(),
      'editCount': entidade.editCount,
    };
  } on Object {
    throw const FalhaSerializacao();
  }
}

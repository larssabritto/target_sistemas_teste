import 'package:prova_conceito_target_sistemas/core/errors/failures.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item.dart';

class ItemGradeDto {
  const ItemGradeDto({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.lastModifiedAt,
    required this.editCount,
  });

  final String id;
  final String text;
  final DateTime createdAt;
  final DateTime lastModifiedAt;
  final int editCount;

  factory ItemGradeDto.fromEntity(GridItem entidade) {
    return ItemGradeDto(
      id: entidade.id,
      text: entidade.text,
      createdAt: entidade.createdAt,
      lastModifiedAt: entidade.lastModifiedAt,
      editCount: entidade.editCount,
    );
  }

  factory ItemGradeDto.fromJson(Map<String, dynamic> json) {
    try {
      return ItemGradeDto(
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

  GridItem toEntity() {
    return GridItem(
      id: id,
      text: text,
      createdAt: createdAt,
      lastModifiedAt: lastModifiedAt,
      editCount: editCount,
    );
  }

  Map<String, dynamic> toJson() {
    try {
      return <String, dynamic>{
        'id': id,
        'text': text,
        'createdAt': createdAt.toIso8601String(),
        'lastModifiedAt': lastModifiedAt.toIso8601String(),
        'editCount': editCount,
      };
    } on Object {
      throw const FalhaSerializacao();
    }
  }
}

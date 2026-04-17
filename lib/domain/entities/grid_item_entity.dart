class GridItemEntity {
  const GridItemEntity({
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

  GridItemEntity copyWith({
    String? text,
    DateTime? lastModifiedAt,
    int? editCount,
  }) {
    return GridItemEntity(
      id: id,
      text: text ?? this.text,
      createdAt: createdAt,
      lastModifiedAt: lastModifiedAt ?? this.lastModifiedAt,
      editCount: editCount ?? this.editCount,
    );
  }
}

class GridItem {
  const GridItem({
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

  GridItem copyWith({
    String? text,
    DateTime? lastModifiedAt,
    int? editCount,
  }) {
    return GridItem(
      id: id,
      text: text ?? this.text,
      createdAt: createdAt,
      lastModifiedAt: lastModifiedAt ?? this.lastModifiedAt,
      editCount: editCount ?? this.editCount,
    );
  }
}

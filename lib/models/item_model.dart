class Item {
  final String id;
  final String name;
  final double price;
  final String category;
  final DateTime createdAt;
  final String? note;

  const Item({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.createdAt,
    this.note,
});
  String get displayNote => (note == null || note!.trim().isEmpty)
      ? 'No notes'
      : note!;
  bool get isExpensive => price > 100;
}

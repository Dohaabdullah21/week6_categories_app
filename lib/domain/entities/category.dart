class Category {
  const Category({required this.id, required this.name, this.createAt});

  static const maxNameLength = 100;

  final int id;
  final String? name;
  final DateTime? createAt;
}

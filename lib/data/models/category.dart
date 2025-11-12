class Category {
  final int id;
  final String name;
  final String? description;
  final String? imageUrl;
  final int sortOrder;
  final bool isActive;

  Category({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
    this.sortOrder = 0,
    this.isActive = true,
  });

  /// Factory untuk membuat objek dari JSON (API → Model)
  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: int.parse(json['id'].toString()),
        name: json['name'] ?? '',
        description: json['description'],
        imageUrl: json['image_url'],
        sortOrder: int.tryParse(json['sort_order']?.toString() ?? '0') ?? 0,
        isActive: json['is_active'] == 1 || json['is_active'] == true,
      );

  /// Konversi ke JSON (Model → API)
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'image_url': imageUrl,
        'sort_order': sortOrder,
        'is_active': isActive ? 1 : 0,
      };
}

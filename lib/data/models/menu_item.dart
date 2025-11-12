class MenuItem {
  final int id;
  final int categoryId;
  final String name;
  final String description;
  final double price;
  final String? imageUrl;
  final bool isAvailable;
  final double ratingAvg;
  final int ratingCount;

  MenuItem({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    this.isAvailable = true,
    this.ratingAvg = 0.0,
    this.ratingCount = 0,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) => MenuItem(
        id: int.parse(json['id'].toString()),
        categoryId: int.parse(json['category_id'].toString()),
        name: json['name'],
        description: json['description'] ?? '',
        price: double.tryParse(json['price'].toString()) ?? 0.0,
        imageUrl: json['image_url'],
        isAvailable: json['is_available'] == 1 || json['is_available'] == true,
        ratingAvg: double.tryParse(json['rating_avg'].toString()) ?? 0.0,
        ratingCount: int.tryParse(json['rating_count'].toString()) ?? 0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'category_id': categoryId,
        'name': name,
        'description': description,
        'price': price,
        'image_url': imageUrl,
        'is_available': isAvailable,
      };
}

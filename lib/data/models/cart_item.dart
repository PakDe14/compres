class CartItem {
  final int id;
  final int menuId;
  final String name;
  final int quantity;
  final double price;

  CartItem({
    required this.id,
    required this.menuId,
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
        id: int.parse(json['id'].toString()),
        menuId: int.parse(json['menu_id'].toString()),
        name: json['name'] ?? '',
        quantity: int.tryParse(json['qty'].toString()) ?? 1,
        price: double.tryParse(json['price'].toString()) ?? 0.0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'menu_id': menuId,
        'name': name,
        'qty': quantity,
        'price': price,
      };
}

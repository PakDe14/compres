class OrderItem {
  final int id;
  final int orderId;
  final int menuId;
  final String name;
  final int quantity;
  final double price;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.menuId,
    required this.name,
    required this.quantity,
    required this.price,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        id: int.parse(json['id'].toString()),
        orderId: int.parse(json['order_id'].toString()),
        menuId: int.parse(json['menu_id'].toString()),
        name: json['name'] ?? '',
        quantity: int.tryParse(json['qty'].toString()) ?? 1,
        price: double.tryParse(json['price'].toString()) ?? 0.0,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'menu_id': menuId,
        'name': name,
        'qty': quantity,
        'price': price,
      };
}

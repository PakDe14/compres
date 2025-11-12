import 'cart_item.dart';

class Cart {
  final int id;
  final int userId;
  final String status;
  final List<CartItem> items;

  Cart({
    required this.id,
    required this.userId,
    required this.status,
    required this.items,
  });

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        id: int.parse(json['id'].toString()),
        userId: int.parse(json['user_id'].toString()),
        status: json['status'] ?? 'active',
        items: (json['items'] as List<dynamic>?)
                ?.map((e) => CartItem.fromJson(e))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'status': status,
        'items': items.map((e) => e.toJson()).toList(),
      };

  double get totalPrice =>
      items.fold(0.0, (sum, item) => sum + (item.price * item.quantity));
}

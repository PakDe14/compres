import 'order_item.dart';

class Order {
  final int id;
  final int userId;
  final int? bookingId;
  final double total;
  final String status; // created, paid, cancelled
  final List<OrderItem> items;

  Order({
    required this.id,
    required this.userId,
    this.bookingId,
    required this.total,
    required this.status,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: int.parse(json['id'].toString()),
        userId: int.parse(json['user_id'].toString()),
        bookingId: json['booking_id'] != null
            ? int.parse(json['booking_id'].toString())
            : null,
        total: double.tryParse(json['total'].toString()) ?? 0.0,
        status: json['status'] ?? 'created',
        items: (json['items'] as List<dynamic>?)
                ?.map((e) => OrderItem.fromJson(e))
                .toList() ??
            [],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'booking_id': bookingId,
        'total': total,
        'status': status,
        'items': items.map((e) => e.toJson()).toList(),
      };
}

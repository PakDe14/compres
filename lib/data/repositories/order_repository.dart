import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/order.dart';
import 'package:cafe_cintanya_disini/data/models/payment.dart';

abstract class OrderRepository {
  Future<Order> createOrder(Map<String, dynamic> data);
  Future<List<Order>> getOrders();
  Future<Payment> payOrder(int orderId, String method);
}

class OrderRepositoryImpl implements OrderRepository {
  final ApiClient api;
  OrderRepositoryImpl(this.api);

  @override
  Future<Order> createOrder(Map<String, dynamic> data) async {
    final response = await api.post(Endpoints.orders, data: data);
    return Order.fromJson(response.data['data']);
  }

  @override
  Future<List<Order>> getOrders() async {
    final response = await api.get(Endpoints.orders);
    final List data = response.data['data'] ?? [];
    return data.map((e) => Order.fromJson(e)).toList();
  }

  @override
  Future<Payment> payOrder(int orderId, String method) async {
    final response = await api.post(Endpoints.payments, data: {
      'order_id': orderId,
      'method': method,
    });
    return Payment.fromJson(response.data['data']);
  }
}

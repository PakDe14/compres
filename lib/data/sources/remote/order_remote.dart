import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/order.dart';
import 'package:cafe_cintanya_disini/data/models/payment.dart';

class OrderRemoteDataSource {
  final ApiClient api;

  OrderRemoteDataSource(this.api);

  Future<Order> createOrder(Map<String, dynamic> data) async {
    final response = await api.post(Endpoints.orders, data: data);
    return Order.fromJson(response.data['data']);
  }

  Future<List<Order>> getOrders() async {
    final response = await api.get(Endpoints.orders);
    final List list = response.data['data'] ?? [];
    return list.map((e) => Order.fromJson(e)).toList();
  }

  Future<Payment> createPayment(int orderId, String method) async {
    final response = await api.post(Endpoints.payments, data: {
      'order_id': orderId,
      'method': method,
    });
    return Payment.fromJson(response.data['data']);
  }

  Future<Payment> getPaymentStatus(int paymentId) async {
    final response = await api.get('${Endpoints.payments}/$paymentId');
    return Payment.fromJson(response.data['data']);
  }
}

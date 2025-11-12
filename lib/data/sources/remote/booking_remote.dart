import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/booking.dart';

class BookingRemoteDataSource {
  final ApiClient api;

  BookingRemoteDataSource(this.api);

  Future<Booking> createBooking(Map<String, dynamic> data) async {
    final response = await api.post(Endpoints.booking, data: data);
    return Booking.fromJson(response.data['data']);
  }

  Future<List<Booking>> getBookings() async {
    final response = await api.get(Endpoints.booking);
    final List list = response.data['data'] ?? [];
    return list.map((e) => Booking.fromJson(e)).toList();
  }

  Future<void> cancelBooking(int id) async {
    await api.delete('${Endpoints.booking}/$id');
  }
}

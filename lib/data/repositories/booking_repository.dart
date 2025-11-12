import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/booking.dart';

abstract class BookingRepository {
  Future<Booking> createBooking(Map<String, dynamic> data);
  Future<List<Booking>> getBookings();
  Future<void> cancelBooking(int bookingId);
}

class BookingRepositoryImpl implements BookingRepository {
  final ApiClient api;
  BookingRepositoryImpl(this.api);

  @override
  Future<Booking> createBooking(Map<String, dynamic> data) async {
    final response = await api.post(Endpoints.booking, data: data);
    return Booking.fromJson(response.data['data']);
  }

  @override
  Future<List<Booking>> getBookings() async {
    final response = await api.get(Endpoints.booking);
    final List data = response.data['data'] ?? [];
    return data.map((e) => Booking.fromJson(e)).toList();
  }

  @override
  Future<void> cancelBooking(int bookingId) async {
    await api.delete('${Endpoints.booking}/$bookingId');
  }
}

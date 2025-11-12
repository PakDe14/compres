import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';

class SettingRepository {
  final ApiClient api;
  SettingRepository(this.api);

  Future<Map<String, dynamic>> getAppMeta() async {
    final response = await api.get(Endpoints.meta);
    return response.data['data'] ?? {};
  }

  Future<void> changeLanguage(String locale) async {
    // bisa simpan ke local storage atau panggil API jika backend mendukung
    // contoh hanya simulasi:
    await Future.delayed(const Duration(milliseconds: 300));
  }
}

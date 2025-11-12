import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/user.dart';

class ProfileRemoteDataSource {
  final ApiClient api;

  ProfileRemoteDataSource(this.api);

  Future<User> getProfile() async {
    final response = await api.get(Endpoints.profile);
    return User.fromJson(response.data['data']);
  }

  Future<User> updateProfile(Map<String, dynamic> data) async {
    final response = await api.put(Endpoints.profile, data: data);
    return User.fromJson(response.data['data']);
  }

  Future<void> changePassword(String oldPass, String newPass) async {
    await api.put('${Endpoints.profile}/password', data: {
      'old_password': oldPass,
      'new_password': newPass,
    });
  }
}

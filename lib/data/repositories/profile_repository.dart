import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/user.dart';

abstract class ProfileRepository {
  Future<User> getProfile();
  Future<User> updateProfile(Map<String, dynamic> data);
}

class ProfileRepositoryImpl implements ProfileRepository {
  final ApiClient api;
  ProfileRepositoryImpl(this.api);

  @override
  Future<User> getProfile() async {
    final response = await api.get(Endpoints.profile);
    return User.fromJson(response.data['data']);
  }

  @override
  Future<User> updateProfile(Map<String, dynamic> data) async {
    final response = await api.put(Endpoints.profile, data: data);
    return User.fromJson(response.data['data']);
  }
}

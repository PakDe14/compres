import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/user.dart';

class AuthRemoteDataSource {
  final ApiClient api;

  AuthRemoteDataSource(this.api);

  Future<User> login(String email, String password) async {
    final response = await api.post(Endpoints.login, data: {
      'email': email,
      'password': password,
    });
    return User.fromJson(response.data['user']);
  }

  Future<User> register(String name, String email, String password) async {
    final response = await api.post(Endpoints.register, data: {
      'name': name,
      'email': email,
      'password': password,
    });
    return User.fromJson(response.data['user']);
  }

  Future<User> getProfile() async {
    final response = await api.get(Endpoints.me);
    return User.fromJson(response.data['user']);
  }
}

import 'package:dio/dio.dart';
import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/user.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<User> register(String name, String email, String password);
  Future<User> getProfile();
}

class AuthRepositoryImpl implements AuthRepository {
  final ApiClient api;

  AuthRepositoryImpl(this.api);

  @override
  Future<User> login(String email, String password) async {
    final response = await api.post(Endpoints.login, data: {
      'email': email,
      'password': password,
    });

    return User.fromJson(response.data['user']);
  }

  @override
  Future<User> register(String name, String email, String password) async {
    final response = await api.post(Endpoints.register, data: {
      'name': name,
      'email': email,
      'password': password,
    });

    return User.fromJson(response.data['user']);
  }

  @override
  Future<User> getProfile() async {
    final response = await api.get(Endpoints.me);
    return User.fromJson(response.data['user']);
  }
}

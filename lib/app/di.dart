import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:cafe_cintanya_disini/core/config/env.dart';
import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/data/repositories/auth_repository.dart';
import 'package:cafe_cintanya_disini/data/repositories/menu_repository.dart';

final sl = GetIt.instance; // service locator

Future<void> initDependencies() async {
  // Dio client global
  sl.registerLazySingleton<Dio>(() => Dio(BaseOptions(baseUrl: Env.baseUrl)));

  // ApiClient wrapper
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<MenuRepository>(() => MenuRepositoryImpl(sl()));

  // Tambahkan repository lain di sini
}

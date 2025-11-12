import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cafe_cintanya_disini/app/app.dart';
import 'package:cafe_cintanya_disini/app/di.dart';
import 'package:cafe_cintanya_disini/core/config/env.dart'; // ✅ pastikan ini ada

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Hapus await karena Env.init() bukan async
  Env.init();

  // ✅ Baru inisialisasi dependency injection
  await initDependencies();

  // ✅ Jalankan aplikasi
  runApp(const ProviderScope(child: CafeApp()));
}

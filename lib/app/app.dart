import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cafe_cintanya_disini/app/router.dart';
import 'package:cafe_cintanya_disini/core/theme/light_theme.dart';
import 'package:cafe_cintanya_disini/core/theme/dark_theme.dart';

class CafeApp extends StatelessWidget {
  const CafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = AppRouter.router;

    return MaterialApp.router(
      title: 'Cafe Cintanya Disini',
      theme: lightThemeData,
      darkTheme: darkThemeData,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}

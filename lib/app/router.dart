import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cafe_cintanya_disini/features/auth/presentation/login_page.dart';
import 'package:cafe_cintanya_disini/features/auth/presentation/register_page.dart';
import 'package:cafe_cintanya_disini/features/booking/presentation/menu_list_page.dart';
import 'package:cafe_cintanya_disini/features/booking/presentation/cart_page.dart';
import 'package:cafe_cintanya_disini/features/booking/presentation/booking_form_page.dart';
import 'package:cafe_cintanya_disini/features/booking/presentation/booking_summary_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (_, __) => const LoginPage()),
      GoRoute(path: '/register', builder: (_, __) => const RegisterPage()),
      GoRoute(path: '/menu', builder: (_, __) => const MenuListPage()),
      GoRoute(path: '/cart', builder: (_, __) => const CartPage()),
      GoRoute(path: '/booking_form', builder: (_, __) => const BookingFormPage()),
      GoRoute(
        path: '/booking_summary',
        builder: (context, state) =>
            BookingSummaryPage(data: state.extra as Map<String, dynamic>),
      ),
    ],
  );
}

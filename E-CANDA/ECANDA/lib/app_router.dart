import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/catalog/presentation/pages/client/home_page.dart';
import '../../features/catalog/presentation/pages/client/search_page.dart';
import '../../features/catalog/presentation/pages/client/product_detail_page.dart';
import '../../features/orders/presentation/pages/client/cart_page.dart';
import '../../features/orders/presentation/pages/client/orders_page.dart';
import '../../features/auth/presentation/pages/client/profile_page.dart';
import '../../features/catalog/presentation/pages/vendor/dashboard_page.dart';
import '../../features/catalog/presentation/pages/vendor/products_page.dart';
import '../../features/catalog/presentation/pages/vendor/orders_page.dart';
import '../../features/delivery/presentation/pages/delivery/home_page.dart';
import '../../features/delivery/presentation/pages/delivery/active_delivery_page.dart';
import '../../features/admin/presentation/pages/admin/dashboard_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/register', builder: (context, state) => const RegisterPage()),
      GoRoute(path: '/client', builder: (context, state) => const ClientHomePage()),
    ],
  );
}
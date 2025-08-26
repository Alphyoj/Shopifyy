import 'package:flutter/material.dart';
import 'views/splash_page.dart';
import 'views/home_page.dart';
import 'views/product_detail_page.dart';
import 'views/cart_page.dart';

class Routes {
  static const String splash = '/';
  static const String home = '/home';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());

      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case productDetail:
        final args = settings.arguments as ProductDetailArgs;
        return MaterialPageRoute(
          builder: (_) => ProductDetailPage(args: args),
        );

      case cart:
        return MaterialPageRoute(builder: (_) => const CartPage());

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}

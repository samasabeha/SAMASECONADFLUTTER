import 'package:flutter/material.dart';
import 'package:second_flutter_vs/second_page.dart';
import 'package:second_flutter_vs/home_page.dart';

class RouterManager {
  static const String home = '/';
  static const String secondPage = '/second';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const MyHomePage(title: 'GM App'),
        );
      case secondPage:
        return MaterialPageRoute(
          builder: (_) => const SecondPage(),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}

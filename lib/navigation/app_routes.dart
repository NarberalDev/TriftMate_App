import 'package:flutter/material.dart';

class AppRoutes {
  const AppRoutes._();

  static const home = '/home';
  static const search = '/search';
  static const sell = '/sell';
  static const orders = '/orders';
  static const profile = '/profile';
  static const favorites = '/favorites';
  static const settings = '/settings';
  static const notifications = '/notifications';
  static const login = '/login';

  static void goToTab(BuildContext context, String route) {
    if (route == home) {
      Navigator.popUntil(context, (entry) => entry.isFirst);
      return;
    }

    Navigator.pushNamedAndRemoveUntil(context, route, (entry) => entry.isFirst);
  }
}

import 'package:flutter/material.dart';

import 'navigation/app_routes.dart';
import 'pages/addproduct_page.dart';
import 'pages/favorites_page.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/notifications_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/orderhistorytracking_page.dart';
import 'pages/profile_page.dart';
import 'pages/search_page.dart';
import 'pages/settings_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ThriftMate',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF8F7F1),
      ),
      home: const OnboardingPage(),
      routes: {
        AppRoutes.home: (_) => const HomePage(userName: 'Chicken Geprek Solo'),
        AppRoutes.search: (_) => const SearchListingPage(),
        AppRoutes.sell: (_) => const AddProduct(),
        AppRoutes.orders: (_) => const OrderHistoryAndTracking(),
        AppRoutes.profile: (_) =>
            const ProfilePage(userName: 'Chicken Geprek Solo'),
        AppRoutes.favorites: (_) => const Favorites(),
        AppRoutes.settings: (_) => const SettingsPage(),
        AppRoutes.notifications: (_) => const NotificationsPage(),
        AppRoutes.login: (_) => const LoginPage(),
      },
    );
  }
}

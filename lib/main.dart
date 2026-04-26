import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/home_screen.dart';
import 'screens/item_detail.dart';
import 'screens/profile_screen.dart'; // 1. Added this import

void main() => runApp(const MyApp());

final GoRouter _router = GoRouter(
  initialLocation: '/home',
  routes: [
    // Home Route
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    // Profile Route - ADDED THIS
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    // Item Detail Route
    GoRoute(
      path: '/home/item/:id',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ItemDetailScreen(id: id);
      },
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Assignment',
      debugShowCheckedModeBanner: false, // Clean up the UI
      theme: ThemeData(
        useMaterial3: true, // Modern look
        colorSchemeSeed: Colors.blue,
      ),
      routerConfig: _router,
    );
  }
}
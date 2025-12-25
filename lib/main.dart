import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

/// Main entry point for ISMAGI Shop app
void main() {
  runApp(const ISMAGIShopApp());
}

/// Root widget of the application
class ISMAGIShopApp extends StatelessWidget {
  const ISMAGIShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App title
      title: 'ISMAGI Shop',
      
      // Remove debug banner for cleaner look
      debugShowCheckedModeBanner: false,
      
      // Set theme
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      
      // Start with login screen
      home: LoginScreen(),
    );
  }
}

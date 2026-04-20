import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CareLink());
}

class CareLink extends StatelessWidget {
  const CareLink({Key? key}) : super(key: key);

  static const Color primaryColor = Color(0xFF667eea);
  static const Color secondaryColor = Color(0xFF764ba2);
  static const Color successColor = Color(0xFF28a745);
  static const Color warningColor = Color(0xFFffc107);
  static const Color errorColor = Color(0xFFdc3545);
  static const Color infoColor = Color(0xFF17a2b8);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Care Link - Healthcare Management',
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

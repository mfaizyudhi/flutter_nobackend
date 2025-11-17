import 'package:capstone_flutter_app/screen/home_screen.dart';
import 'package:capstone_flutter_app/screen/login_screen.dart';
import 'package:capstone_flutter_app/screen/register_screen.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const FloodRiskApp());
}

class FloodRiskApp extends StatelessWidget {
  const FloodRiskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flood Risk App',

      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),

      // ROUTES
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),

        // Home pakai dummy user
        '/home': (context) => const HomeScreen(
              name: "Guest User",
              email: "guest@example.com",
            ),
      },
    );
  }
}

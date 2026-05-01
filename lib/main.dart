import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAofp8xeifSCL7aFRGc083Xt5YWu6xU-GY",
      appId: "1:273552606075:web:d61518cdd4d0ea23c573de",
      messagingSenderId: "273552606075",
      projectId: "gen-lang-client-0949766252",
      authDomain: "gen-lang-client-0949766252.firebaseapp.com",
      storageBucket: "gen-lang-client-0949766252.firebasestorage.app",
    ),
  );
  runApp(const CopperStackAcademy());
}

class CopperStackAcademy extends StatelessWidget {
  const CopperStackAcademy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Small Copper Academy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B2B5E),
          primary: const Color(0xFF0B2B5E),
          secondary: const Color(0xFFA65215),
          surface: const Color(0xFFF8FAFC),
        ),
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        }
        if (snapshot.hasData) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}

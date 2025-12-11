// lib/main.dart
import 'package:exam/features/home/ui/home.dart';
import 'package:exam/features/login/cubit/login_cubit.dart';
import 'package:exam/features/login/ui/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    BlocProvider(
      create: (_) => LoginCubit(),
      child: const MyApp(),
    ),
  );
}


  

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isLoggedIn') ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FutureBuilder<bool>(
        future: checkLogin(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final isLoggedIn = snapshot.data!;
          return isLoggedIn ? HomePage() : LoginScreen();
        },
      ),
    );
  }
}


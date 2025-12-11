import 'package:exam/features/login/cubit/login_cubit.dart';
import 'package:exam/features/login/ui/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void logout(BuildContext context) {
    context.read<LoginCubit>().resetState();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
      
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profile",
          style: GoogleFonts.lato(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 136, 197, 241),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            
            CircleAvatar(
              radius: 55,
              backgroundColor: Colors.green.shade300,
              child: const Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            
            Text(
              "K. Meghana",
              style: GoogleFonts.lato(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            
            Text(
              "Flutter Developer",
              style: GoogleFonts.lato(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(onPressed: () => logout(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 136, 197, 241),
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical:15),
          ),
          child: const Text(
            "log Out",
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),)
          ],
        ),
      ),
    );
  }
}

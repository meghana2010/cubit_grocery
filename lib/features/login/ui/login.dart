import 'package:exam/features/home/ui/home.dart';
import 'package:exam/features/login/cubit/login_cubit.dart';
import 'package:exam/features/login/cubit/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
 bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LoginCubit, LoginState>(
        builder: (context, state) {
          // LOADING
          if (state is LoginLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // SUCCESS → Navigate
          if (state is LoginSuccess) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            });
          }

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("asset/images/backgroundimage.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50.0, vertical: 250),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Text(
                        "Login",
                        style: GoogleFonts.lato(
                          color: Colors.black,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),


                    TextField(
                      controller: emailController,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: "Enter your Email",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                        prefixIcon: const Icon(Icons.email_outlined),
                      ),
                    ),

                    const SizedBox(height: 10),


                    TextField(
                      controller: passwordController,
                      
                      obscureText: !_isPasswordVisible,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: "Enter Your Password",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon:  IconButton(
                         icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.black54,),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                        ), 

                      ),
                      
                    ),

                    const SizedBox(height: 20),

                    Center(
                      child: SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          onPressed: () {
                            final email = emailController.text.trim();
                            final password = passwordController.text.trim();
                            context.read<LoginCubit>().submitLogin(email, password);
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(fontSize: 20, color: Colors.black),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (state is LoginFailure)
                      Text(
                        state.error,
                        style: const TextStyle(color: Colors.red, fontSize: 15),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

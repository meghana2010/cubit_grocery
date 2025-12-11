import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_state.dart';
import 'dart:developer';
import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> submitLogin(String email, String password) async {
    emit(LoginLoading());

    try {
      final url = Uri.parse(
        "https://shaktihormannuat.easycloud.co.in/api/method/shaktihormann.api.getUsers",
      );

      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "usr": email,
          "pwd": password,
        }),
      );

      log("API Status: ${response.statusCode}");
      log("API Response: ${response.body}");

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final userData = jsonData["message"]["data"];

       if (userData != null) {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', true);

  emit(LoginSuccess("Login Successful"));
}
 else {
          emit(LoginFailure("Invalid email or password"));
        }

      } else {
        emit(LoginFailure("Server error: ${response.statusCode}"));
      }

    } catch (e) {
      emit(LoginFailure("Error: $e"));
      log("Exception: $e");
    }
  }

  void resetState() {
    emit(LoginInitial());
  }
}

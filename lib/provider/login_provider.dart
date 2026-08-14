import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:login_bloc/model/login_model.dart';

class LoginProvider {
  final String url = 'https://dummyjson.com/auth/login';

  Future<LoginModel> fetchlogin(String username, String password) async {
    print("API CALL STARTED");

    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password,
        'expiresInMins': 30,
      }),
    );

    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE: ${response.body}");

    if (response.statusCode == 200) {
      print("LOGIN SUCCeSS");

      final data = jsonDecode(response.body);

      return LoginModel.fromJson(data);
    }

    print("LOGIN FAILED");

    throw Exception('Login failed: ${response.body}');
  }
}

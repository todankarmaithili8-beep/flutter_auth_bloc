import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:login_bloc/model/register_model.dart';

class registerProvider {
  final String URL = "https://dummyjson.com/users/add";

  Future<register_model> fetchRegister(
    String firstName,
    String lastName,
    String email,
    String username,
    String password,
    int age,
    String gender,
  ) async {
    final response = await http.post(
      Uri.parse(URL),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'username': username,
        'password': password,
        'age': age,
        'gender': gender,
      }),
    );

    print("REGISTER URL: $URL");
    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE: ${response.body}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsonData = jsonDecode(response.body);

      return register_model.fromJson(jsonData);
    }

    throw Exception('Register failed: ${response.statusCode} ${response.body}');
  }
}

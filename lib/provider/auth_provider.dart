import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:login_bloc/model/home_model.dart';
import 'package:login_bloc/storage/local_storage.dart';

class homeProvider {
  final String url = 'https://dummyjson.com/auth/me';

  final LocalStorage localStorage = LocalStorage();

  Future<home_model> fetchHomeDetails() async {
    // Get saved access token
    final accessToken = await localStorage.getAccessToken();

    print('HOME API ACCESS TOKEN: $accessToken');

    // Check token
    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Access token not found');
    }

    // Home API call with access token
    final response = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    print('HOME API STATUS CODE: ${response.statusCode}');
    print('HOME API RESPONSE: ${response.body}');

    if (response.statusCode == 200) {
      print('Home API Success');

      final data = jsonDecode(response.body);

      return home_model.fromJson(data);
    } else {
      throw Exception(
        'Home API Error: ${response.statusCode} - ${response.body}',
      );
    }
  }
}

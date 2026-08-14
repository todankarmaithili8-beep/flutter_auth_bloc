import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:login_bloc/model/login_model.dart';

class LocalStorage {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<void> saveLoginData(LoginModel loginData) async {
    await storage.write(key: 'accessToken', value: loginData.accessToken ?? '');

    await storage.write(
      key: 'refreshToken',
      value: loginData.refreshToken ?? '',
    );

    await storage.write(key: 'userId', value: loginData.id?.toString() ?? '');

    await storage.write(key: 'username', value: loginData.username ?? '');

    await storage.write(key: 'email', value: loginData.email ?? '');

    await storage.write(key: 'firstName', value: loginData.firstName ?? '');

    await storage.write(key: 'lastName', value: loginData.lastName ?? '');

    await storage.write(key: 'gender', value: loginData.gender ?? '');

    await storage.write(key: 'image', value: loginData.image ?? '');

    print('LOGIN DATA SAVED');
    print('ACCESS TOKEN SAVED: ${loginData.accessToken}');
  }

  // ================= GET ACCESS TOKEN =================

  Future<String?> getAccessToken() async {
    final token = await storage.read(key: 'accessToken');

    print('ACCESS TOKEN READ: $token');

    return token;
  }

  // ================= GET REFRESH TOKEN =================

  Future<String?> getRefreshToken() async {
    return await storage.read(key: 'refreshToken');
  }

  // ================= GET USER ID =================

  Future<int?> getUserId() async {
    final value = await storage.read(key: 'userId');

    if (value == null || value.isEmpty) {
      return null;
    }

    return int.tryParse(value);
  }

  // ================= GET USERNAME =================

  Future<String?> getUsername() async {
    return await storage.read(key: 'username');
  }

  // ================= GET EMAIL =================

  Future<String?> getEmail() async {
    return await storage.read(key: 'email');
  }

  // ================= GET FIRST NAME =================

  Future<String?> getFirstName() async {
    return await storage.read(key: 'firstName');
  }

  // ================= GET LAST NAME =================

  Future<String?> getLastName() async {
    return await storage.read(key: 'lastName');
  }

  // ================= GET GENDER =================

  Future<String?> getGender() async {
    return await storage.read(key: 'gender');
  }

  // ================= GET IMAGE =================

  Future<String?> getImage() async {
    return await storage.read(key: 'image');
  }

  // ================= CLEAR LOGIN DATA =================

  Future<void> clearLoginData() async {
    await storage.deleteAll();

    print('LOGIN DATA CLEARED');
  }
}

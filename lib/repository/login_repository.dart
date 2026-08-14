import 'package:login_bloc/model/login_model.dart';
import 'package:login_bloc/provider/login_provider.dart';
import 'package:login_bloc/storage/local_storage.dart';

class LoginRepository {
  final LoginProvider _loginProvider = LoginProvider();
  final LocalStorage _localStorage = LocalStorage();

  Future<LoginModel> fetchLogin(String username, String password) async {
    // 1. Call API
    final LoginModel loginResponse = await _loginProvider.fetchlogin(
      username,
      password,
    );

    // 2. Save login data in secure storage
    await _localStorage.saveLoginData(loginResponse);

    // 3. Return response to Bloc
    return loginResponse;
  }
}

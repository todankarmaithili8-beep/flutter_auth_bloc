import 'package:login_bloc/model/register_model.dart';
import 'package:login_bloc/provider/register_provider.dart';

class RegisterRepository {
  final registerProvider _registerProvider = registerProvider();

  Future<register_model> fetchRegister(
    String firstName,
    String lastName,
    String email,
    String username,
    String password,
    int age,
    String gender,
  ) async {
    return _registerProvider.fetchRegister(
      firstName,
      lastName,
      email,
      username,
      password,
      age,
      gender,
    );
  }
}

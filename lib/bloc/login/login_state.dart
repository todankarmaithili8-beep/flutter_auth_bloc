import 'package:login_bloc/model/login_model.dart';

abstract class loginState {}

class loginInitial extends loginState {}

class loginLoading extends loginState {}

class loginLoaded extends loginState {
  final LoginModel userLogin;

  loginLoaded(this.userLogin);
}

class loginError extends loginState {}

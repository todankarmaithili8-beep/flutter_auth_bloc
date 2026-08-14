import 'package:login_bloc/model/register_model.dart';

abstract class registerState {}

class registerInitial extends registerState {}

class registerLoading extends registerState {}

class registerLoaded extends registerState {
  final register_model userRegister;

  registerLoaded(this.userRegister);
}

class registerError extends registerState {}

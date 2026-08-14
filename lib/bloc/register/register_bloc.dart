import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:login_bloc/model/register_model.dart';
import 'package:login_bloc/repository/register_repository.dart';
import 'package:login_bloc/bloc/register/register_state.dart';
import 'package:login_bloc/bloc/register/register_event.dart';

class RegisterBloc extends Bloc<registerEvent, registerState> {
  final RegisterRepository registerRepository;

  RegisterBloc({required this.registerRepository}) : super(registerInitial()) {
    on<registerInfo>((event, emit) async {
      emit(registerLoading());

      try {
        final register_model userRegister = await registerRepository
            .fetchRegister(
              event.firstName,
              event.lastName,
              event.email,
              event.username,
              event.password,
              event.age,
              event.gender,
            );

        emit(registerLoaded(userRegister));
      } catch (e, stackTrace) {
        print("REGISTER ERROR: $e");
        print("STACK TRACE: $stackTrace");

        emit(registerError());
      }
    });
  }
}

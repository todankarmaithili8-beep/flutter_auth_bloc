import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/model/login_model.dart';
import 'package:login_bloc/repository/login_repository.dart';
import 'package:login_bloc/bloc/login/login_state.dart';
import 'package:login_bloc/bloc/login/login_event.dart';
import 'package:login_bloc/storage/local_storage.dart';

class LoginBloc extends Bloc<loginEvent, loginState> {
  final LoginRepository loginRepository;

  LoginBloc({required this.loginRepository}) : super(loginInitial()) {
    on<loginInfo>((event, emit) async {
      emit(loginLoading());

      try {
        // ================= LOGIN API CALL =================

        final LoginModel userLogin = await loginRepository.fetchLogin(
          event.username,
          event.password,
        );

        print('LOGIN API SUCCESS');
        print('ACCESS TOKEN: ${userLogin.accessToken}');

        // ================= SAVE LOGIN DATA =================

        final localStorage = LocalStorage();

        await localStorage.saveLoginData(userLogin);

        print('ACCESS TOKEN SAVED SUCCESSFULLY');

        // ================= LOGIN SUCCESS =================

        emit(loginLoaded(userLogin));
      } catch (e) {
        print('Exception while fetching login: $e');

        emit(loginError());
      }
    });
  }
}

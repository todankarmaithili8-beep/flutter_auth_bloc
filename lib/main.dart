import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/bloc/login/login_bloc.dart';
import 'package:login_bloc/bloc/home/home_bloc.dart';
import 'package:login_bloc/bloc/register/register_bloc.dart';
import 'package:login_bloc/repository/login_repository.dart';
import 'package:login_bloc/repository/home_repository.dart';
import 'package:login_bloc/repository/register_repository.dart';
import 'package:login_bloc/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LoginBloc>(
          create: (context) => LoginBloc(loginRepository: LoginRepository()),
        ),

        BlocProvider<HomeBloc>(create: (context) => HomeBloc(HomeRepository())),

        BlocProvider<RegisterBloc>(
          create: (context) =>
              RegisterBloc(registerRepository: RegisterRepository()),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Login App',
        home: const LoginScreen(),
      ),
    );
  }
}

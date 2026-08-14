import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/screens/home_screen.dart';
import 'package:login_bloc/screens/register_screen.dart';
import 'package:login_bloc/bloc/login/login_bloc.dart';
import 'package:login_bloc/bloc/login/login_event.dart';
import 'package:login_bloc/bloc/login/login_state.dart';
import 'package:login_bloc/bloc/home/home_bloc.dart';
import 'package:login_bloc/bloc/home/home_event.dart';
import 'package:login_bloc/bloc/home/home_state.dart';
import 'package:login_bloc/storage/local_storage.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
    checkAccessToken();
  }

  Future<void> checkAccessToken() async {
    final localStorage = LocalStorage();

    final accessToken = await localStorage.getAccessToken();

    print("INIT ACCESS TOKEN: $accessToken");

    if (accessToken != null && accessToken.isNotEmpty) {
      print("ACCESS TOKEN AVAILABLE → HOME API CALL");

      if (!mounted) return;

      context.read<HomeBloc>().add(FetchHomeDetails());
    } else {
      print("ACCESS TOKEN NOT AVAILABLE → HOME API NOT CALL");
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void submitLogin() {
    if (formKey.currentState!.validate()) {
      context.read<LoginBloc>().add(
        loginInfo(
          username: usernameController.text.trim(),
          password: passwordController.text.trim(),
        ),
      );
    }
  }

  void openRegisterScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f3ed),

      body: MultiBlocListener(
        listeners: [
          BlocListener<LoginBloc, loginState>(
            listener: (context, state) {
              // LOGIN SUCCESS
              if (state is loginLoaded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Login successful"),
                    duration: Duration(seconds: 1),
                  ),
                );

                context.read<HomeBloc>().add(FetchHomeDetails());
              }

              // LOGIN ERROR
              if (state is loginError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Login failed")));
              }
            },
          ),

          BlocListener<HomeBloc, HomeState>(
            listener: (context, state) {
              // HOME API SUCCESS
              if (state is HomeLoaded) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.homeData.message ?? "Home API successful",
                    ),
                    duration: const Duration(seconds: 1),
                  ),
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              }

              // HOME API ERROR
              if (state is HomeError) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
        ],

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(5),

              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 650),

                padding: const EdgeInsets.fromLTRB(32, 30, 32, 30),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: Colors.grey.shade300),
                ),

                child: Form(
                  key: formKey,

                  child: Column(
                    children: [
                      // =================================================
                      // LOGIN / REGISTER
                      // =================================================
                      Row(
                        children: [
                          // LOGIN
                          Expanded(
                            child: Container(
                              height: 80,

                              decoration: BoxDecoration(
                                color: const Color(0xfff1efe9),
                                borderRadius: BorderRadius.circular(18),
                              ),

                              alignment: Alignment.center,

                              child: const Text(
                                "Log in",
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),

                          // REGISTER
                          Expanded(
                            child: TextButton(
                              onPressed: openRegisterScreen,

                              child: const Text(
                                "Register",
                                style: TextStyle(
                                  fontSize: 25,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // =================================================
                      // LOCK ICON
                      // =================================================
                      const SizedBox(
                        width: 110,
                        height: 110,

                        child: Icon(
                          Icons.lock_outline,
                          size: 55,
                          color: Color(0xff14518b),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // =================================================
                      // WELCOME
                      // =================================================
                      const Text(
                        "Welcome back",
                        textAlign: TextAlign.center,

                        style: TextStyle(fontSize: 24, color: Colors.black),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Log in to continue",
                        textAlign: TextAlign.center,

                        style: TextStyle(fontSize: 20, color: Colors.black54),
                      ),

                      const SizedBox(height: 20),

                      // =================================================
                      // USERNAME LABEL
                      // =================================================
                      const Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          "Username",

                          style: TextStyle(fontSize: 22, color: Colors.black54),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // =================================================
                      // USERNAME FIELD
                      // =================================================
                      TextFormField(
                        controller: usernameController,

                        keyboardType: TextInputType.text,

                        decoration: InputDecoration(
                          hintText: "Enter your username",

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 10,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: BorderSide(
                              color: Colors.grey.shade400,
                              width: 1.5,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),

                            borderSide: const BorderSide(
                              color: Colors.black54,
                              width: 2,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter username";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 8),

                      // =================================================
                      // PASSWORD LABEL
                      // =================================================
                      const Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          "Password",

                          style: TextStyle(fontSize: 20, color: Colors.black54),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // =================================================
                      // PASSWORD FIELD
                      // =================================================
                      TextFormField(
                        controller: passwordController,

                        obscureText: hidePassword,

                        decoration: InputDecoration(
                          hintText: "Enter your password",

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 10,
                          ),

                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },

                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,

                              color: Colors.grey.shade600,
                            ),
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),

                            borderSide: BorderSide(
                              color: Colors.grey.shade400,
                              width: 1.5,
                            ),
                          ),

                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),

                            borderSide: const BorderSide(
                              color: Colors.black54,
                              width: 2,
                            ),
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter password";
                          }

                          if (value.length < 4) {
                            return "Password must be at least 4 characters";
                          }

                          return null;
                        },
                      ),

                      // =================================================
                      // FORGOT PASSWORD
                      // =================================================
                      Align(
                        alignment: Alignment.centerRight,

                        child: TextButton(
                          onPressed: () {},

                          child: const Text(
                            "Forgot password?",

                            style: TextStyle(fontSize: 15, color: Colors.blue),
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // =================================================
                      // LOGIN BUTTON
                      // =================================================
                      BlocBuilder<LoginBloc, loginState>(
                        builder: (context, state) {
                          // LOGIN LOADING
                          if (state is loginLoading) {
                            return Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(15),
                              ),

                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }

                          // LOGIN BUTTON
                          return SizedBox(
                            width: double.infinity,
                            height: 50,

                            child: ElevatedButton(
                              onPressed: submitLogin,

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,

                                foregroundColor: Colors.white,

                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),

                              child: const Text(
                                "Log in",

                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 15),

                      // =================================================
                      // REGISTER BOTTOM
                      // =================================================
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          const Text(
                            "Don't have an account? ",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),

                          TextButton(
                            onPressed: openRegisterScreen,
                            child: const Text(
                              "Register",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

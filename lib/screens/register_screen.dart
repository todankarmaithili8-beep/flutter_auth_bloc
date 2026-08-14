import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/screens/login_screen.dart';
import 'package:login_bloc/bloc/register/register_bloc.dart';
import 'package:login_bloc/bloc/register/register_event.dart';
import 'package:login_bloc/bloc/register/register_state.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final ageController = TextEditingController();
  final emailController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  bool hidePassword = true;

  String? selectedGender;

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    ageController.dispose();
    emailController.dispose();
    usernameController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  void submitRegister() {
    if (formKey.currentState!.validate()) {
      context.read<RegisterBloc>().add(
        registerInfo(
          firstName: firstNameController.text.trim(),
          lastName: lastNameController.text.trim(),
          age: int.parse(ageController.text.trim()),
          gender: selectedGender!,
          email: emailController.text.trim(),
          username: usernameController.text.trim(),
          password: passwordController.text.trim(),
        ),
      );
    }
  }

  Widget fieldLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.black54),
      ),
    );
  }

  Widget customTextField({
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,

      style: const TextStyle(fontSize: 15, color: Colors.black),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: const TextStyle(fontSize: 15, color: Colors.grey),

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 10,
        ),

        suffixIcon: suffixIcon,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1.3),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Colors.black54, width: 1.5),
        ),
      ),

      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f3ed),

      body: BlocListener<RegisterBloc, registerState>(
        listener: (context, state) {
          if (state is registerLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Registration successful")),
            );

            Navigator.pop(context);
          }

          if (state is registerError) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Registration failed")),
            );
          }
        },

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(15),

              child: Container(
                width: double.infinity,

                constraints: const BoxConstraints(maxWidth: 450),

                padding: const EdgeInsets.fromLTRB(32, 30, 32, 35),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(color: Colors.grey.shade300),
                ),

                child: Form(
                  key: formKey,

                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },

                              child: const Text(
                                "Log in",

                                style: TextStyle(
                                  fontSize: 28,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: Container(
                              height: 80,

                              decoration: BoxDecoration(
                                color: const Color(0xfff1efe9),

                                borderRadius: BorderRadius.circular(15),
                              ),

                              alignment: Alignment.center,

                              child: const Text(
                                "Register",

                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      Container(
                        width: 70,
                        height: 50,

                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xffedf7df),
                        ),

                        child: const Icon(
                          Icons.person_add_alt_1_outlined,
                          size: 28,
                          color: Color(0xff285b12),
                        ),
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        "Create account",

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        "Start your journey with us",

                        style: TextStyle(fontSize: 18, color: Colors.black54),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                fieldLabel("First name"),

                                const SizedBox(height: 7),

                                customTextField(
                                  hint: "First name",
                                  controller: firstNameController,

                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return "Required";
                                    }

                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          // LAST NAME
                          Expanded(
                            child: Column(
                              children: [
                                fieldLabel("Last name"),

                                const SizedBox(height: 7),

                                customTextField(
                                  hint: "Last name",
                                  controller: lastNameController,

                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return "Required";
                                    }

                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                fieldLabel("Age"),

                                const SizedBox(height: 5),

                                customTextField(
                                  hint: "Age",

                                  controller: ageController,

                                  keyboardType: TextInputType.number,

                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return "Required";
                                    }

                                    if (int.tryParse(value) == null) {
                                      return "Invalid age";
                                    }

                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              children: [
                                fieldLabel("Gender"),

                                const SizedBox(height: 5),

                                DropdownButtonFormField<String>(
                                  value: selectedGender,

                                  decoration: InputDecoration(
                                    hintText: "Gender",

                                    hintStyle: const TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey,
                                    ),

                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10,
                                    ),

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),

                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),

                                      borderSide: BorderSide(
                                        color: Colors.grey.shade400,
                                        width: 1.0,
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

                                  items: const [
                                    DropdownMenuItem(
                                      value: "male",
                                      child: Text("Male"),
                                    ),

                                    DropdownMenuItem(
                                      value: "female",
                                      child: Text("Female"),
                                    ),

                                    DropdownMenuItem(
                                      value: "others",
                                      child: Text("others"),
                                    ),
                                  ],

                                  onChanged: (value) {
                                    setState(() {
                                      selectedGender = value;
                                    });
                                  },

                                  validator: (value) {
                                    if (value == null) {
                                      return "Required";
                                    }

                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),
                      fieldLabel("Email"),

                      const SizedBox(height: 7),

                      customTextField(
                        hint: "name@example.com",

                        controller: emailController,

                        keyboardType: TextInputType.emailAddress,

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter email";
                          }

                          if (!value.contains("@")) {
                            return "Enter valid email";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 10),

                      fieldLabel("Username"),

                      const SizedBox(height: 7),

                      customTextField(
                        hint: "Enter username",

                        controller: usernameController,

                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter username";
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 10),
                      fieldLabel("Password"),

                      const SizedBox(height: 7),

                      customTextField(
                        hint: "Enter your password",

                        controller: passwordController,

                        obscureText: hidePassword,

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

                            size: 20,

                            color: Colors.grey.shade600,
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

                      const SizedBox(height: 10),

                      BlocBuilder<RegisterBloc, registerState>(
                        builder: (context, state) {
                          if (state is registerLoading) {
                            return Container(
                              width: double.infinity,
                              height: 50,

                              decoration: BoxDecoration(
                                color: Colors.black,

                                borderRadius: BorderRadius.circular(12),
                              ),

                              child: const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ),
                            );
                          }

                          return SizedBox(
                            width: double.infinity,
                            height: 50,

                            child: ElevatedButton(
                              onPressed: submitRegister,

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,

                                foregroundColor: Colors.white,

                                elevation: 0,

                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),

                              child: const Text(
                                "Create account",

                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 10),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          const Text(
                            "Already have an account?",

                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),

                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },

                            child: const Text(
                              "Log in",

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

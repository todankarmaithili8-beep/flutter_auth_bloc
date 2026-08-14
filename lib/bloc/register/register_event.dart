import 'package:meta/meta.dart';

@immutable
abstract class registerEvent {}

class registerInfo extends registerEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String username;
  final String password;
  final int age;
  final String gender;

  registerInfo({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.username,
    required this.password,
    required this.age,
    required this.gender,
  });
}

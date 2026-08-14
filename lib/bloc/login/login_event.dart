import 'package:meta/meta.dart';

@immutable
abstract class loginEvent {}

class loginInfo extends loginEvent {
  final String username;
  final String password;

  loginInfo({required this.username, required this.password});
}

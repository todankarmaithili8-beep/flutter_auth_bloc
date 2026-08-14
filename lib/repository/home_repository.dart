import 'package:login_bloc/model/home_model.dart';
import 'package:login_bloc/provider/auth_provider.dart';

class HomeRepository {
  final homeProvider _homeProvider = homeProvider();

  Future<home_model> fetchHomeDetails() async {
    return await _homeProvider.fetchHomeDetails();
  }
}

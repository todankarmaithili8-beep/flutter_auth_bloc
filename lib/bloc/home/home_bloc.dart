import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login_bloc/bloc/home/home_event.dart';
import 'package:login_bloc/bloc/home/home_state.dart';
import 'package:login_bloc/repository/home_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;

  HomeBloc(this.homeRepository) : super(HomeInitial()) {
    on<FetchHomeDetails>((event, emit) async {
      emit(HomeLoading());

      try {
        final data = await homeRepository.fetchHomeDetails();

        emit(HomeLoaded(data));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    });
  }
}

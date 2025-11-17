import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeNavigateButtonClickedEvent>(homeNavigateButtonClickedEvent);
  }

  FutureOr<void> homeNavigateButtonClickedEvent(
      HomeNavigateButtonClickedEvent event, Emitter<HomeState> emit) {
    emit(HomeNavToAnotherPage());
  }
}

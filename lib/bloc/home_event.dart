part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}
class HomeNavigateButtonClickedEvent extends HomeEvent{}
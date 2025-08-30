part of 'is_searched_cubit.dart';

sealed class IsSearchedState extends Equatable {
  const IsSearchedState();

  @override
  List<Object> get props => [];
}

final class IsSearchedInitial extends IsSearchedState {}

final class IsSearchedOn extends IsSearchedState {}

final class IsSearchedOff extends IsSearchedState {}

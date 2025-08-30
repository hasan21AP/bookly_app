part of 'book_deatails_cubit.dart';

sealed class BookDeatailsState extends Equatable {
  const BookDeatailsState();

  @override
  List<Object> get props => [];
}

final class BookDeatailsInitial extends BookDeatailsState {}

final class BookDeatailsScreen extends BookDeatailsState {
  final Item item;

  const BookDeatailsScreen({required this.item});
}

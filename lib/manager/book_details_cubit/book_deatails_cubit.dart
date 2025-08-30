import 'package:bookly/data/models/book_model/item.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'book_deatails_state.dart';

class BookDeatailsCubit extends Cubit<BookDeatailsState> {
  BookDeatailsCubit() : super(BookDeatailsInitial());

  void getBookDetails(Item book) {
    emit(BookDeatailsScreen(item: book));
  }
}

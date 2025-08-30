import 'package:bookly/data/models/book_model/item.dart';
import 'package:bookly/data/repos/home_repo_impl.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksState> {
  NewestBooksCubit(this.homeRepoImpl) : super(NewestBooksInitial());

  final HomeRepoImpl homeRepoImpl;

  Future<void> fetchNewestBooks() async {
    /*************  ✨ Windsurf Command ⭐  *************/
    /// Fetch newest books from the Google Books API.
    ///
    /// This function first emits [NewestBooksLoading] state, then fetches the
    /// newest books from the API, and finally emits either [NewestBooksSuccess] or
    /// [NewestBooksFailure] state depending on the result of the API call.
    /*******  fba7b882-1b9e-43ab-8b37-b309d7f1d9bc  *******/
    emit(NewestBooksLoading());
    var result = await homeRepoImpl.getNewestBooks();
    result.fold(
      (failure) {
        emit(NewestBooksFailure(errorMessage: failure.errorMessage));
      },
      (books) {
        emit(NewestBooksSuccess(books: books));
      },
    );
  }

  void isFavoriteOnTap(bool isFavorite) {
    isFavorite == false ? isFavorite = true : isFavorite = false;
  }
}

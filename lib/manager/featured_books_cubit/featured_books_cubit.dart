import 'package:bookly/data/models/book_model/item.dart';
import 'package:bookly/data/repos/home_repo_impl.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  FeaturedBooksCubit(this.homeRepoImpl) : super(FeaturedBooksInitial());

  final HomeRepoImpl homeRepoImpl;

  Future<void> fetchFeaturedtBooks() async {
    emit(FeaturedBooksLoading());
    var result = await homeRepoImpl.getFeaturedBooks();
    result.fold(
      (failure) {
        emit(FeaturedBooksFailure(errorMessage: failure.errorMessage));
      },
      (books) {
        emit(FeaturedBooksSuccess(books: books));
      },
    );
  }
}

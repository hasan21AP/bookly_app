import 'package:bookly/data/api/errors/failures.dart';
import 'package:bookly/data/models/book_model/item.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failures, List<Item>>> getNewestBooks();
  Future<Either<Failures, List<Item>>> getFeaturedBooks();
  Future<Either<Failures, List<Item>>> getSimilarBooks({
    required String category,
  });
}

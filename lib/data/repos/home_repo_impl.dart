import 'package:bookly/core/constants/links.dart';
import 'package:bookly/data/api/errors/failures.dart';
import 'package:bookly/data/api/api_service.dart';
import 'package:bookly/data/models/book_model/item.dart';
import 'package:bookly/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiService;
  Map<String, dynamic> featuredData = {};
  Map<String, dynamic> newestData = {};
  Map<String, dynamic> similarData = {};
  List<Item> featuredBooks = [];
  List<Item> newestBooks = [];
  List<Item> similarBooks = [];

  HomeRepoImpl({required this.apiService});
  @override
  Future<Either<Failures, List<Item>>> getFeaturedBooks() async {
    try {
      featuredData = await apiService.get(
        endPoint: 'volumes?Filter=free-ebooks&${AppLinks.mathEndPoint}',
      );
      // log('Data: ${data}');
      for (var item in featuredData['items']) {
        featuredBooks.add(Item.fromJson(item));
      }
      return right(featuredBooks);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(
        ServerFailure(errorMessage: 'UnExpected Error ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failures, List<Item>>> getNewestBooks() async {
    try {
      newestData = await apiService.get(
        endPoint:
            'volumes?Filter=free-ebooks&sorting=newest&${AppLinks.programmingEndPoint}',
      );
      for (var item in newestData['items']) {
        newestBooks.add(Item.fromJson(item));
      }
      return right(newestBooks);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(
        ServerFailure(errorMessage: 'UnExpected Error ${e.toString()}'),
      );
    }
  }

  @override
  Future<Either<Failures, List<Item>>> getSimilarBooks({
    required String category,
  }) async {
    try {
      similarData = await apiService.get(
        endPoint:
            'volumes?Filter=free-ebooks&sorting=relevance&${AppLinks.mathEndPoint}',
      );
      for (var item in similarData['items']) {
        similarBooks.add(Item.fromJson(item));
      }
      return right(similarBooks);
    } catch (e) {
      if (e is DioException) return Left(ServerFailure.fromDioError(e));
      return Left(
        ServerFailure(errorMessage: 'UnExpected Error ${e.toString()}'),
      );
    }
  }
}


import 'package:bookly/core/errors/failures.dart';
import 'package:bookly/core/utils/api_service.dart';
import 'package:bookly/features/home/data/models/book_model/book_model.dart';
import 'package:bookly/features/home/data/models/book_model/doc.dart';
import 'package:bookly/features/home/data/repos/home_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiService;

  HomeRepoImpl(this.apiService);

  @override
  Future<Either<Failure, List<Doc>>> fetchFeaturedBooks() async {
    try {
      var data = await apiService.get(
        endPoint:
            'search.json?q=flutter&limit=10&fields=key,title,author_name,cover_i,first_publish_year,ratings_average,ratings_count,subject',
      );

      BookModel bookModel = BookModel.fromJson(data);

      return Right(bookModel.docs ?? []);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Doc>>> fetchNewsetBooks() async {
    try {
      var data = await apiService.get(
        endPoint:
            'search.json?q=subject:programming&sort=new&limit=20&fields=key,title,author_name,cover_i,first_publish_year,ratings_average,ratings_count,subject',
      );

      BookModel bookModel = BookModel.fromJson(data);

      var books = bookModel.docs ?? [];

      return Right(books);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure('Unexpected Error, Please try again'));
    }
  }

  @override
  Future<Either<Failure, List<Doc>>> fetchSimilarBooks({
    required String category,
  }) async {
    try {
      var query = Uri(
        queryParameters: {
          'q': 'subject:$category',
          'sort': 'new',
          'limit': '10',
          'fields':
              'key,title,author_name,cover_i,first_publish_year,ratings_average,ratings_count,subject',
        },
      ).query;

      var data = await apiService.get(
        endPoint: 'search.json?$query',
      );

      BookModel bookModel = BookModel.fromJson(data);

      return Right(bookModel.docs ?? []);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioError(e));
      }
      return Left(ServerFailure(e.toString()));
    }
  }
}

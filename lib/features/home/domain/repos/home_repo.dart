import 'package:booklyapp/core/errors/failures.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:dartz/dartz.dart';

abstract class HomeRepo {
  Future<Either<Failure, List<BookEntity>>> fetchFeaturedBooks();
  Future<Either<Failure, List<BookEntity>>> fetchNewstedBooks({
    int pageNumber = 0,
  });
}

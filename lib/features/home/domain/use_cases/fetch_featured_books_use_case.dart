import 'package:booklyapp/core/errors/failures.dart';
import 'package:booklyapp/core/use_cases/use_case.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:booklyapp/features/home/domain/repos/home_repo.dart';
import 'package:dartz/dartz.dart';

class FetchFeaturedBooksUseCase extends UseCase<List<BookEntity>, NoParam> {
  final HomeRepo homeRepo;

  FetchFeaturedBooksUseCase({required this.homeRepo});

  @override
  Future<Either<Failure, List<BookEntity>>> call([NoParam? parm]) async {
    return await homeRepo.fetchFeaturedBooks();
  }
}

class NoParam {}
